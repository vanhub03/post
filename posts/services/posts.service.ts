/* eslint-disable max-lines */
import {
    ForbiddenException,
    Injectable,
    NotFoundException,
    InternalServerErrorException,
    forwardRef,
    Inject,
    BadRequestException,
    Logger
} from '@nestjs/common';
import { difference } from 'lodash';
import { PostDocument, Posts } from '../schemas/post.schema';
import { User } from '~users/schemas/user.schema';
import { UpdatePostDto } from '~posts/http/dto/update-post.dto';
import { CreatePostDto } from '~posts/http/dto/create-post.dto';
import { PostRepository } from '~posts/repositories/post.repository';
import { CategoryService } from '~categories/services/category.service';
import { normalizeForSearch } from '~core/helpers/string.helper';
import { StorageService } from '~storage/services/storage.service';
import { currentLanguage } from '~translations/helpers/translation.helper';
import { extractBlobNames } from '~core/helpers/attachment.helper';
import {
    extractEmbeddedAssets,
    createRichContentSignedUrlMap,
    injectSignedUrlsIntoRichText
} from '../helpers/rich-text.helper';
import { PostSaveRepository } from '~posts/repositories/post-save.repository';
import { mapPostsToResponse } from '../helpers/post-mapping.helper';
import { IParamQuery, IPopulate } from '~core/base/base-repository.interface';
import { PaginationWithCursorResponse } from '~core/http/responses/pagination-with-cursor.response';
import { PaginationParams } from '~core/decorators/pagination.decorator';
import { GetMyPostsDto } from '~posts/http/dto/get-my-posts.dto';
import { GetNextPostDto } from '~posts/http/dto/get-next-post.dto';
import { encodeCursor } from '~search/helpers/cursor';
import { Types, PipelineStage, DeleteResult, ClientSession, Connection, ObjectId } from 'mongoose';
import { InjectConnection } from '@nestjs/mongoose';
import {
    buildSearchContext,
    buildGeoNearStage,
    buildDistanceConversionStage,
    buildLookupStages,
    SearchContext,
    buildMatchStage,
    generateNextCursor
} from '~search/helpers/build-posts-search.mongo';
import { SearchPostDto } from '~search/http/dto/search-post.dto';
import { PostLikeRepository } from '~posts/repositories/post-like.repository';
import { FollowService } from '~follows/services/follow.service';
import { HashtagService } from '~hashtags/services/hashtag.service';
import { PostShareRepository } from '~posts/repositories/post-share.repository';
import { UserBadgeEnum, BADGE_PRIORITY } from '~auth/enums/badge.enum';
import { PostStatusEnum } from '~posts/enums/post-status.enum';
import { PostRateLimitTypeEnum } from '~posts/enums/post-rate-limit-type.enum';
import { POST_LIMIT_CONFIG } from '~core/constants/post.constant';
import { BadgePostService } from './badge-post.service';
import { BadgeAuthProgress } from '~badge-auth/types/badge-auth-progress.type';
import { UserStatisticEnum } from '~users/enums/user-statistic.enum';
import { UserStatisticService } from '~users/services/user-statistic.service';
import { ensureCompleted } from '~core/helpers/promise.helper';
import { PostModerationStateEnum } from '~content-moderation/enums/post-moderation-state.enum';
import { LocationHelper } from '~core/helpers/location.helper';
import { ReportRepository } from '~reports/repositories/report.repository';
import { PostModerationService } from './post-moderation.service';
import { ModerationHelper } from '~content-moderation/helpers/moderation.helper';
import { PostHideRepository } from '~posts/repositories/post-hide.repository';
import { LocationDto } from '~posts/http/dto/location.dto';
import { TextToSpeechService } from '~text-to-speech/services/text-to-speech.service';
import { convertToObjectId } from '~core/helpers/mongo.helper';

@Injectable()
export class PostsService {
    private readonly logger = new Logger(PostsService.name);
    constructor(
        private readonly postRepository: PostRepository,
        private readonly categoryService: CategoryService,
        private readonly storageService: StorageService,
        private readonly postSaveRepository: PostSaveRepository,
        private readonly postLikeRepository: PostLikeRepository,
        private readonly followService: FollowService,
        private readonly hashtagService: HashtagService,
        private readonly postShareRepository: PostShareRepository,
        private readonly badgePostService: BadgePostService,
        private readonly userStatisticService: UserStatisticService,
        @Inject(forwardRef(() => ReportRepository)) readonly reportRepository: ReportRepository,
        private readonly postModerationService: PostModerationService,
        private readonly postHideRepository: PostHideRepository,
        @InjectConnection() private readonly connection: Connection,
        private readonly textToSpeechService: TextToSpeechService
    ) {}

    /** Rate limit result type */
    private readonly NO_LIMIT = { isLimited: false } as const;

    /**
     * Check if user exceeds post rate limit based on their badge
     */
    private async checkPostRateLimit(
        authorId: ObjectId | string,
        badge: UserBadgeEnum
    ): Promise<{
        isLimited: boolean;
        limitType?: PostRateLimitTypeEnum;
        remainingMinutes?: number;
        maxPosts?: number;
    }> {
        if (badge === UserBadgeEnum.GOLD) return this.NO_LIMIT;

        const config = POST_LIMIT_CONFIG[badge] || POST_LIMIT_CONFIG[UserBadgeEnum.NONE];
        const cooldownResult = await this.checkCooldownLimit(authorId, config.cooldownMs);
        if (cooldownResult.isLimited) return cooldownResult;

        const dailyResult = await this.checkDailyPostLimit(authorId, config.maxPostsPer24h);
        if (dailyResult.isLimited) return dailyResult;

        return this.NO_LIMIT;
    }

    /** Check cooldown between posts */
    private async checkCooldownLimit(
        authorId: ObjectId | string,
        cooldownMs: number
    ): Promise<{ isLimited: boolean; limitType?: PostRateLimitTypeEnum; remainingMinutes?: number }> {
        if (cooldownMs <= 0) return this.NO_LIMIT;

        const [lastPost] = await this.postRepository.find({
            where: { author: authorId, status: { $ne: PostStatusEnum.DRAFT } },
            sort: { _id: -1 },
            limit: 1,
            select: 'createdAt'
        });

        if (!lastPost) return this.NO_LIMIT;

        const elapsed = Date.now() - lastPost.createdAt.getTime();
        if (elapsed >= cooldownMs) return this.NO_LIMIT;

        const remainingMs = cooldownMs - elapsed;
        return {
            isLimited: true,
            limitType: PostRateLimitTypeEnum.COOLDOWN,
            remainingMinutes: Math.ceil(remainingMs / 60000)
        };
    }

    /** Check daily post limit (24h window) */
    private async checkDailyPostLimit(
        authorId: ObjectId | string,
        maxPostsPer24h: number
    ): Promise<{ isLimited: boolean; limitType?: PostRateLimitTypeEnum; maxPosts?: number }> {
        if (maxPostsPer24h >= Infinity) return this.NO_LIMIT;

        const toId = convertToObjectId(Date.now() - 86400000);
        const postCount = await this.postRepository.count({
            where: { author: authorId, status: { $ne: PostStatusEnum.DRAFT }, _id: { $gte: toId } }
        });

        if (postCount < maxPostsPer24h) return this.NO_LIMIT;
        return { isLimited: true, limitType: PostRateLimitTypeEnum.DAILY_LIMIT, maxPosts: maxPostsPer24h };
    }

    /**
     * Find a single post by ID
     * @param id - Post ID
     * @param userLoggedIn
     * @returns Promise containing the post with populated relations
     */
    async getPostDetail(id: string, userLoggedIn: User, location?: LocationDto): Promise<Posts> {
        const currentLang = currentLanguage();
        const populateOptions = this.buildPopulateOptions(currentLang);

        const post = await this.postRepository.findOne({
            where: { _id: id },
            populate: populateOptions,
            select: this.buildSelectFields()
        });

        if (!post) {
            throw new NotFoundException({ translate: 'error.post.not_found' });
        }

        const distance = LocationHelper.calculateDistance(location, post.location);

        const mappedPost = await this.mapPostToResponse([post], userLoggedIn, new Map([[String(post._id), distance]]));

        return mappedPost[0];
    }

    async mapPostToResponse(posts: Posts[], user: User, mapDistance?: Map<string, number>): Promise<Posts[]> {
        await this.injectSignedUrlsToPostsContent(posts);
        return mapPostsToResponse(
            posts,
            user,
            this.storageService,
            async (postId, user) => this.hasUserLikedPost(postId, user),
            async (postId, user) => this.hasUserSavedPost(postId, user),
            async (post, user) => this.followService.isFollowing(String(user._id), String(post.author?._id)),
            mapDistance
        );
    }

    /**
     * Get the next post for a user (for swipe/auto-next feature)
     * @param dto - DTO containing userId and optional currentPostId cursor
     * @param userLoggedIn - Currently logged in user
     * @param userId - User ID of the post owner
     * @returns Promise containing the next post
     */
    async getNextPostByUser(dto: GetNextPostDto, userLoggedIn: User, userId: string): Promise<Posts> {
        const currentLang = currentLanguage();
        const populateOptions = this.buildPopulateOptions(currentLang);

        const filter: Record<string, unknown> = {
            author: userId,
            status: PostStatusEnum.PUBLISHED
        };

        if (dto.currentPostId) {
            filter._id = { $lt: dto.currentPostId };
        }

        const post = await this.postRepository.findOne({
            where: filter,
            populate: populateOptions,
            select: this.buildSelectFields(),
            sort: { _id: -1 }
        });

        if (!post) {
            return;
        }

        const distance = LocationHelper.calculateDistance(dto, post.location);
        const mappedPost = await this.mapPostToResponse([post], userLoggedIn, new Map([[String(post._id), distance]]));
        return mappedPost[0];
    }

    async hasUserLikedPost(postId: string, user: User): Promise<boolean> {
        return this.postLikeRepository.exists({
            where: {
                post: postId,
                user: user._id
            }
        });
    }

    async hasUserSavedPost(postId: string, user: User): Promise<boolean> {
        return this.postSaveRepository.exists({
            where: {
                post: postId,
                user: user._id
            }
        });
    }

    /**
     * Create a new post
     * @param postData - Post creation data
     * @param author - Post author
     * @returns Promise containing the created post
     * @throws BadRequestException if rate limited (after saving as DRAFT)
     */
    async create(postData: CreatePostDto, author: User): Promise<PostDocument | BadgeAuthProgress> {
        // Check rate limiting based on user's badge
        const rateLimitResult = await this.checkPostRateLimit(author._id, author.badge);
        const postStatus = rateLimitResult.isLimited ? PostStatusEnum.DRAFT : PostStatusEnum.PENDING;

        const category = await this.categoryService.findOne(postData.category);
        const locationGeoJSON = LocationHelper.buildLocationGeoJSON(postData.location);
        const blobNames = extractBlobNames(postData.attachments);

        // Extract embedded assets from rich content for moderation and tracking
        const embeddedAssets = extractEmbeddedAssets(postData.richContent);

        const createdPost = await this.postRepository.createOne({
            data: {
                ...postData,
                embeddedAssets,
                searchText: this.buildSearchText(postData),
                category: category._id,
                author: author?._id,
                location: locationGeoJSON,
                status: postStatus,
                authorBadge: author.badge,
                authorBadgePriority: BADGE_PRIORITY[author.badge] || BADGE_PRIORITY[UserBadgeEnum.NONE],
                moderationState: rateLimitResult.isLimited ? undefined : PostModerationStateEnum.PENDING
            }
        });

        if (postData.hashTags?.length) {
            await this.hashtagService.processHashtags(postData.hashTags);
        }

        await this.storageService.saveToTrackUserUpload(blobNames, createdPost._id);

        if (rateLimitResult.isLimited) {
            return Object.assign(createdPost, rateLimitResult);
        }

        await this.userStatisticService.updateUserStatistic(author._id, UserStatisticEnum.POSTS, 1);
        return this.badgePostService.advanceNextStatus(createdPost, author);
    }

    private hasChangedModerationContents(postData: UpdatePostDto, existingPost: PostDocument): boolean {
        const newTextHash = ModerationHelper.getTextHash(postData.title, postData.content);
        const existingTextHash = ModerationHelper.getTextHash(existingPost.title, existingPost.content);
        if (newTextHash !== existingTextHash) {
            return true;
        }

        const newAttachments = postData.attachments?.map((attachment) => attachment.blobName);
        const existingAttachments = existingPost.attachments?.map((attachment) => attachment.blobName);
        if (newAttachments.length !== existingAttachments.length) {
            return true;
        }

        const differenceAttachments = difference(newAttachments, existingAttachments);
        if (differenceAttachments.length) {
            return true;
        }

        return false;
    }

    private async updateHashtags(postData: UpdatePostDto, existingPost: PostDocument): Promise<void> {
        const decrementHashtags = difference(existingPost.hashTags || [], postData.hashTags || []);
        if (postData.hashTags) {
            const newHashtags = difference(postData.hashTags || [], existingPost.hashTags || []);
            if (newHashtags.length) {
                await this.hashtagService.processHashtags(newHashtags);
            }

            if (decrementHashtags.length) {
                await this.hashtagService.decrementHashtagCounts(decrementHashtags);
            }
        }
    }

    /**
     * Update an existing post
     * For DRAFT posts: checks rate limit and publishes if not limited
     * For non-DRAFT posts: updates content normally
     * @param id - Post ID
     * @param postData - Post update data
     * @param author - Post author (for authorization)
     * @returns Promise containing the updated post
     */
    async update(id: string, postData: UpdatePostDto, author: User): Promise<PostDocument | BadgeAuthProgress> {
        const populateOptions = this.buildPopulateOptions(currentLanguage());
        const existingPost = await this.postRepository.findOneOrFail({
            where: { _id: id, author: author._id }
        });

        // Handle DRAFT posts with rate limit check
        if (existingPost.status === PostStatusEnum.DRAFT) {
            return this.updateDraftPost(id, postData, existingPost, author, populateOptions);
        }

        // Handle non-DRAFT posts (PUBLISHED, REJECTED)
        if (![PostStatusEnum.PUBLISHED, PostStatusEnum.REJECTED].includes(existingPost.status)) {
            throw new BadRequestException({ translate: 'error.post.not_allowed_to_update' });
        }

        await this.updateHashtags(postData, existingPost);
        const hasChangedModerationContents = this.hasChangedModerationContents(postData, existingPost);

        // Extract embedded assets from rich content for moderation
        const embeddedAssets = extractEmbeddedAssets(postData.richContent);

        const post = await this.postRepository.findOneAndUpdate({
            where: { _id: id, author: author._id },
            data: {
                ...postData,
                embeddedAssets,
                location: LocationHelper.buildLocationGeoJSON(postData.location),
                searchText: this.buildSearchText(postData),
                status: hasChangedModerationContents ? PostStatusEnum.PENDING : existingPost.status,
                moderationState: hasChangedModerationContents
                    ? PostModerationStateEnum.PENDING
                    : existingPost.moderationState
            },
            options: { new: true, lean: true },
            populate: populateOptions
        });

        if (hasChangedModerationContents) {
            await this.postModerationService.queuePostModeration(String(post._id));
        }

        return post;
    }

    /**
     * Update a DRAFT post with rate limit check
     * If limited: saves content but keeps DRAFT status
     * If not limited: publishes the post
     */
    private async updateDraftPost(
        id: string,
        postData: UpdatePostDto,
        existingPost: PostDocument,
        author: User,
        populateOptions: IPopulate<PostDocument>[]
    ): Promise<PostDocument | BadgeAuthProgress> {
        const rateLimitResult = await this.checkPostRateLimit(author._id, author.badge);
        await this.updateHashtags(postData, existingPost);

        const commonData = {
            ...postData,
            location: LocationHelper.buildLocationGeoJSON(postData.location),
            searchText: this.buildSearchText(postData)
        };

        const updateData = {
            ...commonData,
            ...(rateLimitResult.isLimited
                ? { status: PostStatusEnum.DRAFT }
                : {
                      status: PostStatusEnum.PENDING,
                      createdAt: new Date(),
                      moderationState: PostModerationStateEnum.PENDING
                  })
        };

        const updatedPost = await this.postRepository.findOneAndUpdate({
            where: { _id: id, author: author._id },
            data: updateData,
            options: { new: true },
            populate: rateLimitResult.isLimited ? undefined : populateOptions
        });

        if (rateLimitResult.isLimited) {
            return Object.assign(updatedPost, rateLimitResult);
        }

        await this.userStatisticService.updateUserStatistic(author._id, UserStatisticEnum.POSTS, 1);
        return this.badgePostService.advanceNextStatus(updatedPost, author);
    }

    /**
     * Delete a post with transaction support
     * @param postId - Post ID
     * @param author - Post author (for authorization)
     * @returns Promise<void>
     */
    async delete(postId: string, author: User): Promise<void> {
        const post = await this.postRepository.findOne({
            where: { _id: postId, author: author._id }
        });

        if (!post) {
            throw new ForbiddenException({ translate: 'error.post.not_found_author' });
        }

        const session = await this.connection.startSession();
        let deletedPost: DeleteResult;
        try {
            await session.withTransaction(async () => {
                deletedPost = await this.postRepository.deleteOne({
                    where: { _id: postId, author: author._id },
                    session
                });

                await this.deletePostInteractions(postId, session);
                await this.reportRepository.deleteMany({
                    where: { 'target.post': post._id },
                    session
                });
            });

            if (deletedPost.deletedCount > 0) {
                // Decrement the post count for the author
                await this.userStatisticService.updateUserStatistic(author._id, UserStatisticEnum.POSTS, -1);

                if (post.hashTags?.length) {
                    await this.hashtagService.decrementHashtagCounts(post.hashTags);
                }

                // Delete TTS records for this post
                await this.textToSpeechService.deleteByPostId(postId);
            }
        } catch (error) {
            throw new InternalServerErrorException(
                { translate: 'error.post.delete_failed' },
                `Failed to delete post: ${error.message}`
            );
        } finally {
            await session.endSession();
        }
    }

    async deletePostInteractions(
        postId: string,
        session?: ClientSession
    ): Promise<[DeleteResult, DeleteResult, DeleteResult, DeleteResult]> {
        return ensureCompleted([
            this.postLikeRepository.deleteMany({ where: { post: postId }, session }),
            this.postSaveRepository.deleteMany({ where: { post: postId }, session }),
            this.postShareRepository.deleteMany({ where: { post: postId }, session }),
            this.postHideRepository.deleteMany({ where: { post: postId }, session })
        ]);
    }

    /**
     * Build populate options with language filtering
     */
    public buildPopulateOptions(currentLang: string): IPopulate<PostDocument>[] {
        return [
            {
                path: 'author',
                select: '-password -email -user'
            },
            {
                path: 'category',
                match: { 'translations.locale': currentLang },
                transform: (doc: any) => {
                    if (!doc) return null;
                    return { _id: doc._id, name: doc.translations?.find((t: any) => t.locale === currentLang)?.name };
                }
            }
        ];
    }

    private buildSelectFields(): string {
        return '-location.coordinates -location.type';
    }

    /**
     * Sort posts array according to Elasticsearch order
     * This maintains the sort order from ES when querying MongoDB
     * Made public so it can be used by SearchService
     */
    public sortPostsByESOrder(posts: Posts[], esOrderedIds: string[]): Posts[] {
        // Create a map for quick lookup
        const postMap = new Map<string, Posts>();
        posts.forEach((post) => {
            postMap.set(post._id.toString(), post);
        });

        // Return posts in the same order as ES results
        return esOrderedIds.map((id) => postMap.get(id)).filter(Boolean) as Posts[];
    }

    /**
     * Build aggregation pipeline for "My Posts" - simplified sort by newest first
     * Reuses functions from build-posts-search.mongo.ts but with different sort order
     */
    private buildMyPostsAggregationPipeline(context: SearchContext): PipelineStage[] {
        const pipeline: PipelineStage[] = [];

        if (context.isGeo && context.lat && context.lng) {
            pipeline.push(...buildGeoNearStage(context));
            pipeline.push(...buildDistanceConversionStage());
        } else {
            pipeline.push(...buildMatchStage(context));
        }

        if (context.decodedCursor) {
            pipeline.push(...this.buildMyPostsCursorPaginationStage(context));
        }

        pipeline.push(...this.buildMyPostsSortStage());

        pipeline.push({ $limit: context.perPage });

        pipeline.push(...buildLookupStages(context));

        return pipeline;
    }

    /**
     * Build sort stage for my posts - simple sort by newest first (createdAt only)
     */
    private buildMyPostsSortStage(): PipelineStage[] {
        const sortOrder = { _id: -1 as const };
        return [{ $sort: sortOrder }];
    }

    /**
     * Build cursor pagination for my posts - simple sort by _id only
     */
    private buildMyPostsCursorPaginationStage(context: SearchContext): PipelineStage[] {
        const cursor = context.decodedCursor;
        if (!cursor) return [];

        const clauses = [{ $lt: ['$_id', new Types.ObjectId(cursor.id)] }];

        return [{ $match: { $expr: { $or: clauses } } }];
    }

    /**
     * Generate next cursor for my posts - simple cursor with _id only
     */
    private generateMyPostsNextCursor(items: Posts[]): string | null {
        if (items.length === 0) {
            return null;
        }

        const lastItem = items[items.length - 1];
        const cursorData = {
            id: String(lastItem._id)
        };

        return encodeCursor(cursorData);
    }

    /**
     * Build search text from post content
     */
    public buildSearchText(postData: CreatePostDto | UpdatePostDto): string {
        const searchParts = [
            postData.title,
            postData.content,
            postData.hashTags?.join(' '),
            postData.location?.name,
            postData.location?.address?.formatted
        ].filter(Boolean);

        return normalizeForSearch(searchParts.join(' '));
    }

    async getMyPosts(
        userLoggedIn: User,
        pagination: PaginationParams,
        params: GetMyPostsDto
    ): Promise<PaginationWithCursorResponse<Posts>> {
        return this.getMyPostsWithMongo(userLoggedIn, pagination, params);
    }

    private async getMyPostsWithMongo(
        userLoggedIn: User,
        pagination: PaginationParams,
        params: GetMyPostsDto
    ): Promise<PaginationWithCursorResponse<Posts>> {
        const searchParams: SearchPostDto = {
            user: userLoggedIn._id.toString(),
            searchQuery: undefined,
            category: undefined,
            status: params.status,
            lat: params.lat,
            lng: params.lng
        };

        const context = buildSearchContext(pagination, searchParams);
        const pipeline = this.buildMyPostsAggregationPipeline(context);

        const items = await this.postRepository.aggregate(pipeline);
        const nextCursor = this.generateMyPostsNextCursor(items);

        return {
            items: await this.mapPostToResponse(items, userLoggedIn),
            nextCursor
        };
    }

    async getPostsByHashtag(
        hashtag: string,
        pagination: PaginationParams,
        user: User
    ): Promise<PaginationWithCursorResponse<Posts>> {
        const searchParams: SearchPostDto = {
            hashtag
        };

        const context = buildSearchContext(pagination, searchParams);

        const pipeline = this.hashtagService.buildPostsByHashtagPipeline(context);
        const items = await this.postRepository.aggregate(pipeline);

        const nextCursor = generateNextCursor(items, context);

        return {
            items: await this.mapPostToResponse(items, user),
            nextCursor
        };
    }

    async updatePostsByAuthorBadge(userId: string, badge: UserBadgeEnum): Promise<void> {
        await this.postRepository.updateMany({
            where: { author: userId },
            data: {
                authorBadge: badge,
                authorBadgePriority: BADGE_PRIORITY[badge] || BADGE_PRIORITY[UserBadgeEnum.NONE]
            }
        });
    }

    async find(params: IParamQuery<PostDocument>): Promise<PostDocument[]> {
        return this.postRepository.find(params);
    }

    async findOne(params: IParamQuery<PostDocument>): Promise<PostDocument | null> {
        return this.postRepository.findOne(params);
    }

    async findOneOrFail(params: IParamQuery<PostDocument>): Promise<PostDocument> {
        return this.postRepository.findOneOrFail(params);
    }

    private async injectSignedUrlsToPostsContent(posts: Posts[]): Promise<void> {
        const allAssets = new Set<string>();
        const parsedContentsMap = new Map<string, any[]>();

        for (const post of posts) {
            if (post.content) {
                const contentTrimmed = post.content.trim();

                if (contentTrimmed.startsWith('[{')) {
                    try {
                        const parsedContent = JSON.parse(post.content);
                        parsedContentsMap.set(String(post._id), parsedContent);

                        const assetsFromContent = extractEmbeddedAssets(parsedContent);
                        const postAssets = [...(post.embeddedAssets || []), ...assetsFromContent];

                        postAssets.forEach((asset) => allAssets.add(asset));
                    } catch (e) {
                        this.logger.error(`Can not parse content JSON for post ${post._id}`, e);
                    }
                }
            }
        }

        const uniqueAssets = Array.from(allAssets);
        if (uniqueAssets.length === 0) return;

        const richContentSignedUrls = await createRichContentSignedUrlMap(uniqueAssets, this.storageService);

        for (const post of posts) {
            const parsedContent = parsedContentsMap.get(String(post._id));
            if (parsedContent && parsedContent.length > 0) {
                const updatedContent = injectSignedUrlsIntoRichText(parsedContent, richContentSignedUrls);
                post.content = JSON.stringify(updatedContent);
            }
        }
    }
}

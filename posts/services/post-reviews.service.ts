import { ForbiddenException, Injectable, NotFoundException } from '@nestjs/common';
import { User } from '~users/schemas/user.schema';
import { StorageService } from '~storage/services/storage.service';
import { PostReviewRepository } from '~posts/repositories/post-review.repository';
import { PostRepository } from '~posts/repositories/post.repository';
import { CreateReviewPostDto } from '~posts/http/dto/create-review-post.dto';
import { UpdateReviewPostDto } from '~posts/http/dto/update-review-post.dto';
import { extractBlobNames, mapAttachmentToPublicUrl } from '~core/helpers/attachment.helper';
import { PaginationParams } from '~core/decorators/pagination.decorator';
import { PaginationResponse } from '~core/http/responses/pagination.response';
import { PostReviewDocument } from '~posts/schemas/post-review.schema';
import { PostDocument } from '~posts/schemas/post.schema';
import { Types } from 'mongoose';
import { addAvatarAndBannerUrls } from '~core/helpers/user-profile.helper';
import { difference } from 'lodash';
import { FollowService } from '~follows/services/follow.service';
import { MAX_REVIEW_COUNT } from '~core/constants/post.constant';
import { ReviewPermissionEnum } from '~posts/enums/review-permission.enum';
import { NotificationTypeEnum } from '~notifications/enums/notification-type.enum';
import { NotificationRuleEngineService } from '~notifications/services/notification-rule-engine.service';

@Injectable()
export class PostReviewsService {
    constructor(
        private readonly postReviewRepository: PostReviewRepository,
        private readonly storageService: StorageService,
        private readonly postRepository: PostRepository,
        private readonly followService: FollowService,
        private readonly notificationRuleEngineService: NotificationRuleEngineService
    ) {}

    async calculateReviewAvgRating(postId: string): Promise<number> {
        const res = await this.postReviewRepository.aggregate<{ _id: null; avgRating: number }>([
            {
                $match: {
                    post: new Types.ObjectId(postId)
                }
            },
            {
                $group: {
                    _id: null,
                    avgRating: { $avg: '$rating' }
                }
            }
        ]);
        return res[0]?.avgRating;
    }

    async reviewPost(reviewDto: CreateReviewPostDto, user: User, postId: string) {
        const post = await this.validatePostExists(postId);
        await this.validateReviewPermissions(post, user);

        const review = await this.createReview(reviewDto, user, post);
        await this.updatePostStatistics(String(post._id), 1);
        const blobNames = extractBlobNames(reviewDto.attachments);

        if (blobNames.length) {
            await this.storageService.saveToTrackUserUpload(blobNames, review._id);
        }

        // Don't send notification if user reviews their own post
        if (post.author.toString() !== user._id.toString()) {
            await this.notificationRuleEngineService.handleImmediateEvent({
                userId: post.author.toString(),
                type: NotificationTypeEnum.POST_REVIEW,
                actorId: user._id.toString(),
                data: {
                    postId: String(post._id),
                    reviewId: String(review._id),
                    postTitle: post.title,
                    rating: reviewDto.rating
                }
            });
        }

        return await this.mapPostReviewToResponse(user, {
            ...review,
            user: user
        });
    }

    async deleteReviewPost(reviewId: string, user: User, postId: string) {
        const post = await this.validatePostExists(postId);

        const deletedReview = await this.postReviewRepository.findOneAndDelete({
            where: { _id: reviewId, user: user._id, post: post._id }
        });

        if (!deletedReview) {
            throw new NotFoundException({
                translate: 'error.post.review_not_found'
            });
        }

        if (deletedReview.attachments?.length > 0) {
            await this.storageService.saveToTrackUserUpload(extractBlobNames(deletedReview.attachments), null);
        }

        await this.updatePostStatistics(String(post._id), -1);

        return { deleted: true };
    }

    async updateReviewPost(reviewId: string, user: User, postId: string, reviewDto: UpdateReviewPostDto) {
        const post = await this.validatePostExists(postId);

        const existingReview = await this.postReviewRepository.findOne({
            where: { _id: reviewId, user: user._id, post: post._id }
        });
        if (!existingReview) {
            throw new NotFoundException({
                translate: 'error.post.review_not_found'
            });
        }
        const oldBlobNames = extractBlobNames(existingReview.attachments);
        const newBlobNames = extractBlobNames(reviewDto.attachments);

        const review = await this.postReviewRepository.findOneAndUpdate({
            where: { _id: reviewId },
            data: {
                $set: {
                    rating: reviewDto.rating,
                    content: reviewDto.content,
                    attachments: reviewDto.attachments
                }
            },
            options: {
                new: true,
                lean: true
            }
        });

        const deletedBlobNames = difference(oldBlobNames, newBlobNames);
        if (deletedBlobNames.length) {
            await this.storageService.saveToTrackUserUpload(deletedBlobNames, null);
        }
        if (newBlobNames.length) {
            await this.storageService.saveToTrackUserUpload(newBlobNames, review._id);
        }

        await this.updatePostStatistics(String(post._id), 0);

        return await this.mapPostReviewToResponse(user, review);
    }

    async getPostReviews(
        postId: string,
        userLoggedIn: User,
        { page, perPage }: PaginationParams
    ): Promise<PaginationResponse<PostReviewDocument>> {
        const post = await this.validatePostExists(postId);
        const query = { post: post._id };

        const result = await this.postReviewRepository.paginate(query, {
            page,
            limit: perPage,
            populate: [{ path: 'user', select: '-password' }, { path: 'userProfile' }],
            sort: { _id: -1 },
            lean: true
        });

        const mappedReviews = await this.mapPostReviewsToResponse(userLoggedIn, result.items);

        return {
            ...result,
            items: mappedReviews
        };
    }

    async mapPostReviewToResponse(userLoggedIn: User, review: PostReviewDocument): Promise<PostReviewDocument> {
        const userReview = review.user as User;
        const isFollowing = await this.followService.isFollowing(String(userLoggedIn._id), String(userReview._id));
        userReview.userProfile = await addAvatarAndBannerUrls(userReview.userProfile, this.storageService);
        userReview.isFollowing = isFollowing;
        if (review.attachments?.length > 0) {
            return {
                ...review,
                user: userReview,
                attachments: await Promise.all(
                    review.attachments.map((attachment) => mapAttachmentToPublicUrl(attachment, this.storageService))
                )
            };
        }

        return review;
    }

    async mapPostReviewsToResponse(userLoggedIn: User, reviews: PostReviewDocument[]): Promise<PostReviewDocument[]> {
        return await Promise.all(reviews.map((review) => this.mapPostReviewToResponse(userLoggedIn, review)));
    }

    private async validateReviewPermissions(post: PostDocument, user: User): Promise<void> {
        if (String(post.author) === String(user._id)) {
            throw new ForbiddenException({
                translate: 'error.post.review_own_post'
            });
        }

        if (post.reviewPermission === ReviewPermissionEnum.NO_REVIEWS) {
            throw new ForbiddenException({
                translate: 'error.post.reviews_not_allowed'
            });
        }

        if (post.reviewPermission === ReviewPermissionEnum.FOLLOWERS) {
            const isFollowing = await this.followService.isFollowing(String(user._id), String(post.author));
            if (!isFollowing) {
                throw new ForbiddenException({
                    translate: 'error.post.only_followers_can_review'
                });
            }
        }

        const userReviewCount = await this.postReviewRepository.count({
            where: {
                post: post._id,
                user: user._id
            }
        });

        if (userReviewCount >= MAX_REVIEW_COUNT[user.badge]) {
            throw new ForbiddenException({
                translate: 'error.post.review_limit_reached',
                args: { limit: MAX_REVIEW_COUNT[user.badge] }
            });
        }
    }

    private async createReview(
        reviewDto: CreateReviewPostDto,
        user: User,
        post: PostDocument
    ): Promise<PostReviewDocument> {
        const review = await this.postReviewRepository.createOne({
            data: {
                post: post._id,
                user: user._id,
                rating: reviewDto.rating,
                content: reviewDto.content,
                attachments: reviewDto.attachments
            }
        });

        const blobNames: string[] = extractBlobNames(reviewDto.attachments);
        await this.storageService.saveToTrackUserUpload(blobNames, review._id);

        return review;
    }

    private async updatePostStatistics(postId: string, reviewCountChange: number): Promise<void> {
        const reviewAvgRating = await this.calculateReviewAvgRating(postId);

        await this.postRepository.updateOne({
            where: { _id: postId },
            data: {
                $inc: { reviewCount: reviewCountChange },
                $set: { reviewAvgRating }
            }
        });
    }

    private async validatePostExists(postId: string): Promise<PostDocument> {
        const post = await this.postRepository.findOne({
            where: {
                _id: postId
            },
            select: '_id reviewPermission author title'
        });

        if (!post) {
            throw new NotFoundException({
                translate: 'error.post.not_found'
            });
        }

        return post;
    }
}

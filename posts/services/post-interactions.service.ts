import { BadRequestException, Injectable, Logger, NotFoundException } from '@nestjs/common';
import { User } from '~users/schemas/user.schema';
import { StorageService } from '~storage/services/storage.service';
import { PostShareRepository } from '~posts/repositories/post-share.repository';
import { PostLikeRepository } from '~posts/repositories/post-like.repository';
import { PostSaveRepository } from '~posts/repositories/post-save.repository';
import { PostViewRepository } from '~posts/repositories/post-view.repository';
import { CreatePostShareDto } from '~posts/http/dto/create-post-share.dto';
import { PaginationParams } from '~core/decorators/pagination.decorator';
import { PostRepository } from '~posts/repositories/post.repository';
import { PostDocument } from '~posts/schemas/post.schema';
import { mapPostsToResponse } from '../helpers/post-mapping.helper';
import { FollowService } from '~follows/services/follow.service';
import { currentLanguage } from '~translations/helpers/translation.helper';
import { PostsService } from './posts.service';
import { PostHideRepository } from '~posts/repositories/post-hide.repository';
import { NotificationRuleEngineService } from '~notifications/services/notification-rule-engine.service';
import { NotificationAction } from '~notifications/enums/notification-action.enum';

@Injectable()
export class PostInteractionsService {
    private readonly logger = new Logger(PostInteractionsService.name);
    constructor(
        private readonly postShareRepository: PostShareRepository,
        private readonly postLikeRepository: PostLikeRepository,
        private readonly postSaveRepository: PostSaveRepository,
        private readonly postViewRepository: PostViewRepository,
        private readonly storageService: StorageService,
        private readonly followService: FollowService,
        private readonly postRepository: PostRepository,
        private readonly postsService: PostsService,
        private readonly postHideRepository: PostHideRepository,
        private readonly notificationRuleEngineService: NotificationRuleEngineService
    ) {}

    async sharePost(shareDto: CreatePostShareDto, user: User, postId: string) {
        const post = await this.validatePostExists(postId);

        const updatedShare = await this.postShareRepository.updateOne({
            where: {
                post: post._id,
                user: user._id,
                channel: shareDto.channel
            },
            data: {
                post: post._id,
                user: user._id,
                channel: shareDto.channel
            },
            options: {
                upsert: true
            }
        });
        if (updatedShare.upsertedCount > 0) {
            await this.postRepository.updateOne({
                where: {
                    _id: post._id
                },
                data: {
                    $inc: {
                        shareCount: 1
                    }
                }
            });
        }
    }

    async likePost(postId: string, user: User) {
        const post = await this.validatePostExists(postId);

        const oldLike = await this.postLikeRepository.findOneAndUpdate({
            where: {
                post: post._id,
                user: user._id
            },
            data: {
                $setOnInsert: { post: post._id, user: user._id }
            },
            options: {
                upsert: true,
                projection: {
                    _id: 1
                }
            }
        });

        if (!oldLike) {
            await this.postRepository.updateOne({
                where: {
                    _id: post._id
                },
                data: {
                    $inc: {
                        likeCount: 1
                    }
                }
            });

            // Don't send notification if user likes their own post
            if (post.author.toString() !== user._id.toString()) {
                await this.notificationRuleEngineService.handleLikeEvent(
                    user._id.toString(),
                    post._id.toString(),
                    post.author.toString(),
                    post.title,
                    NotificationAction.ADD
                );
            }
        }

        return {
            liked: true
        };
    }

    async unlikePost(postId: string, user: User) {
        const post = await this.validatePostExists(postId);

        const oldLike = await this.postLikeRepository.findOneAndDelete({
            where: {
                post: post._id,
                user: user._id
            }
        });

        if (oldLike) {
            await this.postRepository.updateOne({
                where: {
                    _id: post._id,
                    likeCount: { $gt: 0 }
                },
                data: {
                    $inc: {
                        likeCount: -1
                    }
                }
            });

            // Cancel pending like notification
            if (post.author.toString() !== user._id.toString()) {
                await this.notificationRuleEngineService.handleLikeEvent(
                    user._id.toString(),
                    post._id.toString(),
                    post.author.toString(),
                    post.title,
                    NotificationAction.REMOVE
                );
            }
        }

        return {
            unliked: true
        };
    }

    async hasUserLikedPost(postId: string, user: User): Promise<boolean> {
        return await this.postLikeRepository.exists({
            where: {
                post: postId,
                user: user._id
            }
        });
    }

    async savePost(postId: string, user: User) {
        const post = await this.validatePostExists(postId);

        await this.postSaveRepository.updateOne({
            where: {
                post: post._id,
                user: user._id
            },
            data: {
                post: post._id,
                user: user._id
            },
            options: {
                upsert: true
            }
        });

        return {
            saved: true
        };
    }

    async unsavePost(postId: string, user: User) {
        const post = await this.validatePostExists(postId);

        await this.postSaveRepository.deleteOne({
            where: {
                post: post._id,
                user: user._id
            }
        });
    }

    async hidePost(postId: string, user: User) {
        const post = await this.validatePostExists(postId);

        if (String(post.author) === String(user._id)) {
            throw new BadRequestException({
                translate: 'error.post.cannot_hide_own_post'
            });
        }

        await this.postHideRepository.updateOne({
            where: {
                post: post._id,
                user: user._id
            },
            data: {
                post: post._id,
                user: user._id
            },
            options: {
                upsert: true
            }
        });

        return {
            hidden: true
        };
    }

    async hasUserSavedPost(postId: string, user: User) {
        const save = await this.postSaveRepository.findOne({
            where: {
                post: postId,
                user: user._id
            },
            select: '_id'
        });

        return !!save;
    }

    /**
     * Track a view for a post by a user
     * Each user can view a post maximum 3 times
     * Updates post's viewCount when view is successfully tracked
     * @param postId - Post ID
     * @param user - User object
     * @returns true if view was tracked, false if limit exceeded
     */
    async trackPostView(postId: string, user: User): Promise<void> {
        const postView = await this.postViewRepository.findOne({
            where: {
                post: postId,
                user: user._id
            },
            select: '_id viewCount post'
        });

        if (!postView || postView.viewCount < 3) {
            await Promise.all([
                this.postViewRepository.updateOne({
                    where: {
                        post: postId,
                        user: user._id
                    },
                    data: {
                        $inc: { viewCount: 1 }
                    },
                    options: {
                        upsert: true
                    }
                }),
                this.postRepository.updateOne({
                    where: {
                        _id: postId
                    },
                    data: {
                        $inc: { viewCount: 1 }
                    }
                })
            ]);
        }
    }

    private async validatePostExists(postId: string): Promise<PostDocument> {
        const post = await this.postRepository.findOne({
            where: {
                _id: postId
            },
            select: '_id author title'
        });

        if (!post) {
            throw new NotFoundException({
                translate: 'error.post.not_found'
            });
        }

        return post;
    }

    async getUserSavedPosts(user: User, { perPage, cursor }: PaginationParams) {
        const currentLang = currentLanguage();
        const postSaves = await this.postSaveRepository.cursorPaginateWithPopulate(
            { user: user._id },
            {
                limit: perPage,
                sort: { _id: -1 },
                select: '_id post',
                lean: true,
                cursor
            }
        );

        const postIds = postSaves.items.map((item) => item.post._id);
        const posts = await this.postRepository.find({
            where: {
                _id: { $in: postIds }
            },
            populate: this.postsService.buildPopulateOptions(currentLang),
            select: '-location.coordinates -location.type'
        });

        const mappedPosts = await mapPostsToResponse(
            posts,
            user,
            this.storageService,
            (postId, user) => this.hasUserLikedPost(postId, user),
            (postId, user) => this.hasUserSavedPost(postId, user),
            (post, user) => this.followService.isFollowing(String(user._id), String(post.author?._id))
        );
        const byId = new Map(mappedPosts.map((post) => [String(post._id), post]));

        return {
            items: postSaves.items.map((item) => ({
                ...byId.get(String(item.post)),
                postSaveId: item._id
            })),
            nextCursor: postSaves.nextCursor
        };
    }
}

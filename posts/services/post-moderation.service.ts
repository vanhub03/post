import { Injectable, Logger } from '@nestjs/common';
import { PostRepository } from '~posts/repositories/post.repository';
import { AttachmentTypeEnum } from '~core/constants/post.constant';
import { PostStatusEnum } from '~posts/enums/post-status.enum';
import { PostModerationStateEnum } from '~content-moderation/enums/post-moderation-state.enum';
import { ModerationDelegate } from '~content-moderation/delegates/moderation.delegate';
import { TextModerationService } from '~content-moderation/services/text-moderation.service';
import { VideoStartModerationService } from '~content-moderation/services/video-start-moderation.service';
import { ImageModerationService } from '~content-moderation/services/image-moderation.service';
import { ModerationHelper } from '~content-moderation/helpers/moderation.helper';
import { env } from '~config/env.config';
import { isVideoBlobName } from '../helpers/rich-text.helper';

@Injectable()
export class PostModerationService {
    private readonly logger = new Logger(PostModerationService.name);

    constructor(
        private readonly postRepository: PostRepository,
        private readonly moderationDelegate: ModerationDelegate,
        private readonly textModerationService: TextModerationService,
        private readonly imageModerationService: ImageModerationService,
        private readonly videoStartModerationService: VideoStartModerationService
    ) {}

    /**
     * Queue a post for content moderation
     * Enqueues separate jobs for text, images, videos, and embedded assets
     * @param postId - Post ID
     */
    async queuePostModeration(postId: string): Promise<void> {
        try {
            const post = await this.postRepository.findOne({ where: { _id: postId } });

            if (!post) {
                this.logger.warn(`Post ${postId} not found, skipping moderation queue`);
                return;
            }

            if (
                !env.MODERATION.TEXT_MODERATION_ENABLED &&
                !env.MODERATION.IMAGE_MODERATION_ENABLED &&
                !env.MODERATION.VIDEO_MODERATION_ENABLED
            ) {
                await this.approvePostWithoutModeration(postId);
                return;
            }

            await Promise.all([
                this.moderateText(postId, post.title, post.content),
                this.queueAttachmentModeration(postId, post.attachments),
                this.queueEmbeddedAssetModeration(postId, post.embeddedAssets)
            ]);

            this.logger.log(`Queued moderation jobs for post ${postId}`);
        } catch (error: unknown) {
            const errorMessage = error instanceof Error ? error.message : 'Unknown error';
            const errorStack = error instanceof Error ? error.stack : undefined;
            this.logger.error(`Failed to queue moderation jobs for post ${postId}: ${errorMessage}`, errorStack);
            throw error;
        }
    }

    /**
     * Queue text moderation job for post title and content
     * @param postId - Post ID
     * @param title - Post title
     * @param content - Post content
     */
    private async moderateText(postId: string, title?: string, content?: string): Promise<void> {
        if (!env.MODERATION.TEXT_MODERATION_ENABLED) {
            return;
        }

        if (title || content) {
            await this.moderationDelegate.enqueue(this.textModerationService, {
                postId,
                textHash: ModerationHelper.getTextHash(title, content)
            });
        }
    }

    /**
     * Approve a post without going through moderation
     * Sets the post status to PUBLISHED and moderation state to APPROVED
     * @param postId - Post ID
     */
    async approvePostWithoutModeration(postId: string): Promise<void> {
        await this.postRepository.updateOne({
            where: { _id: postId },
            data: {
                moderationState: PostModerationStateEnum.APPROVED,
                status: PostStatusEnum.PUBLISHED,
                publishedAt: new Date()
            }
        });
    }

    /**
     * Queue moderation for post attachments (images and videos)
     */
    private async queueAttachmentModeration(postId: string, attachments?: any[]): Promise<void> {
        if (!attachments?.length) return;

        const jobs = attachments.map((attachment, index) => {
            const { blobName, type } = attachment;
            const service =
                type === AttachmentTypeEnum.IMAGE ? this.imageModerationService : this.videoStartModerationService;

            return this.moderationDelegate.enqueue(service, {
                postId,
                attachmentIndex: index,
                blobName
            });
        });

        await Promise.all(jobs);
    }

    /**
     * Queue moderation for embedded assets in rich content
     */
    private async queueEmbeddedAssetModeration(postId: string, embeddedAssets?: string[]): Promise<void> {
        if (!embeddedAssets?.length) return;

        const jobs = embeddedAssets.map((blobName) => {
            const service = isVideoBlobName(blobName) ? this.videoStartModerationService : this.imageModerationService;

            return this.moderationDelegate.enqueue(service, {
                postId,
                blobName,
                isEmbeddedAsset: true
            });
        });

        await Promise.all(jobs);
    }
}

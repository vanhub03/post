import { Processor, WorkerHost } from '@nestjs/bullmq';
import { Job, Queue } from 'bullmq';
import { Logger } from '@nestjs/common';
import { InjectQueue } from '@nestjs/bullmq';
import { POST_CLEANUP_QUEUE, CLEANUP_DRAFTS_PROCESS } from '../constants/queue-name.constants';
import { PostRepository } from '../repositories/post.repository';
import { PostStatusEnum } from '../enums/post-status.enum';
import { StorageService } from '~storage/services/storage.service';
import { env } from '~config/env.config';
import { convertToObjectId } from '~core/helpers/mongo.helper';
import { Types } from 'mongoose';
import { PostDocument } from '../schemas/post.schema';

interface CleanupDraftsJobPayload {
    batchSize: number;
    startedAt: string;
    totalDeleted?: number;
}

const BATCH_SIZE = 100;

@Processor(POST_CLEANUP_QUEUE)
export class PostCleanupProcessor extends WorkerHost {
    private readonly logger = new Logger(PostCleanupProcessor.name);

    constructor(
        private readonly postRepository: PostRepository,
        private readonly storageService: StorageService,
        @InjectQueue(POST_CLEANUP_QUEUE) private readonly cleanupQueue: Queue
    ) {
        super();
    }

    async process(job: Job<CleanupDraftsJobPayload>): Promise<void> {
        if (job.name !== CLEANUP_DRAFTS_PROCESS) {
            this.logger.warn(`Unknown job name: ${job.name}`);
            return;
        }

        const { startedAt, totalDeleted = 0 } = job.data;
        await this.processCleanupBatch(startedAt, totalDeleted);
    }

    private async processCleanupBatch(startedAt: string, totalDeleted: number): Promise<void> {
        const retentionDays = env.POST.DRAFT_RETENTION_DAYS;
        const cutoffId = this.getCutoffObjectId(retentionDays);

        const draftPosts = await this.findOldDrafts(cutoffId);
        if (draftPosts.length === 0) {
            this.logCompletion(totalDeleted, retentionDays, startedAt);
            return;
        }

        const blobNames = this.extractBlobNames(draftPosts);
        if (blobNames.length > 0) {
            await this.deleteFilesFromStorage(blobNames);
        }

        const deletedCount = await this.deletePosts(draftPosts);
        const newTotalDeleted = totalDeleted + deletedCount;
        const remainingCount = await this.countRemainingDrafts(cutoffId);

        this.logger.log(
            `Batch: deleted ${deletedCount} posts (>${retentionDays}d), ${blobNames.length} files. Remaining: ~${remainingCount}`
        );

        await this.queueNextBatchOrComplete(remainingCount, startedAt, newTotalDeleted, retentionDays);
    }

    private getCutoffObjectId(retentionDays: number): Types.ObjectId {
        const cutoffDate = Date.now() - retentionDays * 24 * 60 * 60 * 1000;
        return convertToObjectId(cutoffDate);
    }

    private async findOldDrafts(cutoffId: Types.ObjectId): Promise<PostDocument[]> {
        return this.postRepository.find({
            where: { status: PostStatusEnum.DRAFT, _id: { $lt: cutoffId } },
            select: '_id attachments',
            limit: BATCH_SIZE
        });
    }

    private extractBlobNames(posts: PostDocument[]): string[] {
        const blobNames: string[] = [];
        for (const post of posts) {
            post.attachments?.forEach((a) => a.blobName && blobNames.push(a.blobName));
        }
        return blobNames;
    }

    private async deletePosts(posts: PostDocument[]): Promise<number> {
        const postIds = posts.map((p) => p._id);
        const result = await this.postRepository.deleteMany({ where: { _id: { $in: postIds } } });
        return result.deletedCount || 0;
    }

    private async countRemainingDrafts(cutoffId: Types.ObjectId): Promise<number> {
        return this.postRepository.count({
            where: { status: PostStatusEnum.DRAFT, _id: { $lt: cutoffId } }
        });
    }

    private async queueNextBatchOrComplete(
        remaining: number,
        startedAt: string,
        totalDeleted: number,
        retentionDays: number
    ): Promise<void> {
        if (remaining > 0) {
            await this.cleanupQueue.add(CLEANUP_DRAFTS_PROCESS, {
                batchSize: BATCH_SIZE,
                startedAt,
                totalDeleted
            });
        } else {
            this.logCompletion(totalDeleted, retentionDays, startedAt);
        }
    }

    private logCompletion(totalDeleted: number, retentionDays: number, startedAt: string): void {
        this.logger.log(
            `Draft cleanup done. Deleted: ${totalDeleted}, Retention: ${retentionDays}d, Started: ${startedAt}`
        );
    }

    private async deleteFilesFromStorage(blobNames: string[]): Promise<void> {
        const results = await Promise.allSettled(
            blobNames.map((blobName) => this.storageService.deleteIfExists(blobName))
        );

        const failures = results.filter((r) => r.status === 'rejected');
        if (failures.length > 0) {
            this.logger.warn(`Failed to delete ${failures.length}/${blobNames.length} files from storage`);
        }
    }
}

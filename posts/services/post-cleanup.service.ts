import { Injectable, Logger } from '@nestjs/common';
import { InjectQueue } from '@nestjs/bullmq';
import { Queue, Job } from 'bullmq';
import { POST_CLEANUP_QUEUE, CLEANUP_DRAFTS_PROCESS } from '../constants/queue-name.constants';

@Injectable()
export class PostCleanupService {
    private readonly logger = new Logger(PostCleanupService.name);

    constructor(@InjectQueue(POST_CLEANUP_QUEUE) private readonly cleanupQueue: Queue) {}

    /**
     * Start a job to cleanup draft posts
     * This will process drafts in batches of 100
     * @returns Promise containing the created job
     */
    async startCleanupDraftsJob(): Promise<Job> {
        this.logger.log('Starting draft posts cleanup job');
        return this.cleanupQueue.add(CLEANUP_DRAFTS_PROCESS, {
            batchSize: 100,
            startedAt: new Date().toISOString()
        });
    }
}

import { Controller, Logger } from '@nestjs/common';
import { Cron } from '@nestjs/schedule';
import { env } from '~config/env.config';
import { PostCleanupService } from '~posts/services/post-cleanup.service';
import { DistributedLockService } from '~core/services/distributed-lock.service';

const DRAFT_CLEANUP_LOCK_KEY = 'cron:post:draft-cleanup';
const LOCK_TTL = 60 * 1000; // 1 minute lock

@Controller()
export class PostCronController {
    private readonly logger = new Logger(PostCronController.name);

    constructor(
        private readonly postCleanupService: PostCleanupService,
        private readonly distributedLockService: DistributedLockService
    ) {}

    @Cron(env.POST.DRAFT_CLEANUP_CRON_SCHEDULE, {
        disabled: !env.POST.DRAFT_CLEANUP_CRON_ENABLED
    })
    async cleanupDraftPosts(): Promise<void> {
        if (!env.POST.DRAFT_CLEANUP_CRON_ENABLED) {
            return;
        }

        // Acquire distributed lock to prevent duplicate execution in cluster mode
        let lock;
        try {
            lock = await this.distributedLockService.acquireLock(DRAFT_CLEANUP_LOCK_KEY, LOCK_TTL);
        } catch {
            this.logger.debug('Draft cleanup cron skipped - another instance is running');
            return;
        }

        try {
            this.logger.debug('Executing draft cleanup cron job');
            await this.postCleanupService.startCleanupDraftsJob();
        } finally {
            // Release lock
            await lock.release();
        }
    }
}

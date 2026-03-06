import { Injectable, Logger, OnModuleInit } from '@nestjs/common';
import { InjectQueue } from '@nestjs/bullmq';
import { Queue } from 'bullmq';
import { env } from '~config/env.config';
import { TTS_SYNTHESIS_QUEUE } from '~text-to-speech/constants/queue-name.constants';

@Injectable()
export class TtsQueueCleanupService implements OnModuleInit {
    private readonly logger = new Logger(TtsQueueCleanupService.name);

    constructor(@InjectQueue(TTS_SYNTHESIS_QUEUE) private readonly ttsQueue: Queue) {}

    async onModuleInit(): Promise<void> {
        if (!env.QUEUE.TTS_AUTO_CLEAR) {
            return;
        }

        this.logger.warn('Auto-clearing TTS queue on startup');

        try {
            await this.ttsQueue.pause();
            await this.ttsQueue.obliterate({ force: true });
        } catch (error) {
            this.logger.error('Failed to auto-clear TTS queue', error);
        } finally {
            await this.ttsQueue.resume();
        }
    }
}

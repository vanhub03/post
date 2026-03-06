import { Processor } from '@nestjs/bullmq';
import { Job } from 'bullmq';
import { BaseProcessor } from '~core/decorators/base.processor';
import { TTS_SYNTHESIS_QUEUE } from '~text-to-speech/constants/queue-name.constants';
import { SYNTHESIZE_PROCESS } from '~text-to-speech/constants/process-name.constants';
import { TextToSpeechService } from '~text-to-speech/services/text-to-speech.service';
import { VieNeuTtsClientService } from '~text-to-speech/services/vieneu-tts-client.service';
import { TtsSynthesisJobPayload } from '~text-to-speech/types/tts-synthesis-job.type';

@Processor(TTS_SYNTHESIS_QUEUE, {
    lockDuration: 120000,
    stalledInterval: 60000,
    maxStalledCount: 1
})
export class TextToSpeechProcessor extends BaseProcessor {
    constructor(
        private readonly vieNeuTtsClientService: VieNeuTtsClientService,
        private readonly textToSpeechService: TextToSpeechService
    ) {
        super();
    }

    async process(job: Job<TtsSynthesisJobPayload>): Promise<void> {
        const { ttsId, text, voiceCode, type, chunkIndex, totalChunks } = job.data;

        if (job.name !== SYNTHESIZE_PROCESS) {
            this.logger.warn(`Unknown job name: ${job.name}`);
            return;
        }

        try {
            this.logger.debug(`Starting ${type} synthesis for TTS: ${ttsId}, chunk ${chunkIndex + 1}/${totalChunks}`);

            const audioBuffer = await this.vieNeuTtsClientService.synthesize(text, voiceCode);
            await this.textToSpeechService.saveChunkBuffer(ttsId, type, chunkIndex, audioBuffer);

            this.logger.debug(
                `Successfully completed ${type} synthesis for TTS: ${ttsId}, chunk ${chunkIndex + 1}/${totalChunks}`
            );
        } catch (error) {
            this.logger.error(`Error during ${type} synthesis for TTS ${ttsId}, chunk ${chunkIndex}:`, error);
            throw error; // Re-throw to trigger BullMQ retry mechanism
        }
    }
}

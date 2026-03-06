import { Module, forwardRef } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { BullModule } from '@nestjs/bullmq';
import { TextToSpeech, TextToSpeechSchema } from '~text-to-speech/schemas/text-to-speech.schema';
import { TextToSpeechRepository } from '~text-to-speech/repositories/text-to-speech.repository';
import { TextToSpeechService } from '~text-to-speech/services/text-to-speech.service';
import { VieNeuTtsClientService } from '~text-to-speech/services/vieneu-tts-client.service';
import { TtsQueueCleanupService } from '~text-to-speech/services/tts-queue-cleanup.service';
import { TextToSpeechController } from '~text-to-speech/http/controllers/text-to-speech.controller';
import { TextToSpeechProcessor } from '~text-to-speech/processors/text-to-speech.processor';
import { TTS_SYNTHESIS_QUEUE } from '~text-to-speech/constants/queue-name.constants';
import { PostsModule } from '~posts/posts.module';
import { env } from '~config/env.config';

@Module({
    imports: [
        MongooseModule.forFeature([{ name: TextToSpeech.name, schema: TextToSpeechSchema }]),
        BullModule.registerQueue({
            name: TTS_SYNTHESIS_QUEUE,
            defaultJobOptions: {
                removeOnComplete: true,
                removeOnFail: env.QUEUE.REMOVE_ON_FAIL
            }
        }),
        forwardRef(() => PostsModule)
    ],
    controllers: [TextToSpeechController],
    providers: [
        TextToSpeechRepository,
        TextToSpeechService,
        VieNeuTtsClientService,
        TtsQueueCleanupService,
        TextToSpeechProcessor
    ],
    exports: [TextToSpeechService, VieNeuTtsClientService, TextToSpeechRepository]
})
export class TextToSpeechModule {}

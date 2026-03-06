import { Injectable, Logger, BadRequestException, NotFoundException } from '@nestjs/common';
import { InjectQueue } from '@nestjs/bullmq';
import { Queue } from 'bullmq';
import { TextToSpeechRepository } from '~text-to-speech/repositories/text-to-speech.repository';
import { TextToSpeechDocument, AudioChunk } from '~text-to-speech/schemas/text-to-speech.schema';
import { VoiceAccentEnum, VOICE_CHOICE_MAP } from '~text-to-speech/enums/voice-accent.enum';
import { PostDocument } from '~posts/schemas/post.schema';
import { SyncedPostTypeEnum } from '~text-to-speech/enums/synced-post-type.enum';
import { PostRepository } from '~posts/repositories/post.repository';
import { StorageService } from '~storage/services/storage.service';
import { UPLOAD_TYPE_ENUM } from '~storage/constants/file.constant';
import { TTS_SYNTHESIS_QUEUE } from '~text-to-speech/constants/queue-name.constants';
import { SYNTHESIZE_PROCESS } from '~text-to-speech/constants/process-name.constants';
import { TtsSynthesisJobPayload } from '~text-to-speech/types/tts-synthesis-job.type';
import { TextUtil } from '~text-to-speech/utils/text.util';
import { TtsStatusEnum } from '~text-to-speech/enums/tts-status.enum';

const POST_TYPE_CONFIG = {
    [SyncedPostTypeEnum.TITLE]: {
        sourceField: 'title',
        audioField: 'titleAudioChunks',
        totalField: 'titleTotalChunks',
        statusField: 'titleStatus'
    },
    [SyncedPostTypeEnum.CONTENT]: {
        sourceField: 'content',
        audioField: 'contentAudioChunks',
        totalField: 'contentTotalChunks',
        statusField: 'contentStatus'
    }
};

@Injectable()
export class TextToSpeechService {
    private readonly logger = new Logger(TextToSpeechService.name);
    private readonly MAX_CHUNK_LENGTH = 300;

    constructor(
        private readonly textToSpeechRepository: TextToSpeechRepository,
        private readonly postRepository: PostRepository,
        private readonly storageService: StorageService,
        @InjectQueue(TTS_SYNTHESIS_QUEUE) private readonly ttsQueue: Queue<TtsSynthesisJobPayload>
    ) {}

    /**
     * Create or retrieve TTS with Atomic Upsert
     */
    async createOrGetTts(post: PostDocument, voiceAccent: VoiceAccentEnum | string): Promise<TextToSpeechDocument> {
        let resolvedVoiceCode = VOICE_CHOICE_MAP[VoiceAccentEnum.NORTH];

        if (Object.values(VOICE_CHOICE_MAP).includes(voiceAccent as string)) {
            resolvedVoiceCode = voiceAccent as string;
        } else if (VOICE_CHOICE_MAP[voiceAccent as VoiceAccentEnum]) {
            resolvedVoiceCode = VOICE_CHOICE_MAP[voiceAccent as VoiceAccentEnum];
        }

        const ttsRecord = await this.textToSpeechRepository.findOneAndUpdate({
            where: { postId: post._id, voiceAccent },
            data: {
                $setOnInsert: {
                    postId: post._id,
                    voiceAccent,
                    voiceCode: resolvedVoiceCode,
                    titleStatus: TtsStatusEnum.PENDING,
                    contentStatus: TtsStatusEnum.PENDING,
                    titleAudioChunks: [],
                    contentAudioChunks: []
                }
            },
            options: { new: true, upsert: true }
        });

        await this.syncMissingTypes(ttsRecord, post);
        return ttsRecord;
    }

    private async syncMissingTypes(
        ttsRecord: TextToSpeechDocument,
        post: PostDocument,
        forceRetry = false
    ): Promise<void> {
        const types = [SyncedPostTypeEnum.TITLE, SyncedPostTypeEnum.CONTENT];

        await Promise.all(types.map((type) => this.syncType(ttsRecord, post, type, forceRetry)));
    }

    private async syncType(
        ttsRecord: TextToSpeechDocument,
        post: PostDocument,
        type: SyncedPostTypeEnum,
        forceRetry: boolean
    ): Promise<void> {
        const config = POST_TYPE_CONFIG[type];
        const currentStatus = ttsRecord[config.statusField] as TtsStatusEnum;

        const currentChunks = ttsRecord[config.audioField] as AudioChunk[];
        const totalChunks = ttsRecord[config.totalField] as number;

        if (currentStatus === TtsStatusEnum.COMPLETED && !forceRetry) {
            this.logger.debug(`Skipping ${type} (Completed)`);
            return;
        }

        if (currentStatus === TtsStatusEnum.PENDING || forceRetry) {
            this.logger.log(`Full synthesis for ${type} (Status: ${currentStatus}, Force: ${forceRetry})`);
            await this.dispatchSynthesisJob(ttsRecord, post, type, { isFullRun: true });
            return;
        }

        if (currentStatus === TtsStatusEnum.PROCESSING || currentStatus === TtsStatusEnum.FAILED) {
            const missingIndices = this.getMissingChunkIndices(currentChunks, totalChunks);

            if (missingIndices.length > 0) {
                this.logger.warn(
                    `Repairing ${type}: Found ${missingIndices.length} missing chunks: [${missingIndices.join(', ')}]`
                );
                await this.dispatchSynthesisJob(ttsRecord, post, type, {
                    isFullRun: false,
                    targetIndices: missingIndices
                });
            } else {
                this.logger.debug(
                    `Status is ${currentStatus} but all ${totalChunks} chunks are present. Waiting for status update...`
                );
                if (currentChunks.length === totalChunks && totalChunks > 0) {
                    await this.textToSpeechRepository.findByIdAndUpdate(String(ttsRecord._id), {
                        [config.statusField]: TtsStatusEnum.COMPLETED
                    });
                }
            }
        }
    }

    async handleCallback(
        ttsId: string,
        blobUrl: string,
        type: SyncedPostTypeEnum,
        chunkIndex: number
    ): Promise<TextToSpeechDocument> {
        const ttsRecord = await this.textToSpeechRepository.findById(ttsId);
        if (!ttsRecord) throw new NotFoundException({ translate: 'error.text_to_speech.not_found' });

        const fileName = `${UPLOAD_TYPE_ENUM.TEXT_TO_SPEECH}/${ttsId}-${type}-${ttsRecord.voiceAccent}-${chunkIndex}.wav`;
        const { blobName } = await this.storageService.copyFileFromUrl(blobUrl, fileName);
        return this.appendChunk(ttsRecord, type, chunkIndex, blobName);
    }

    async saveChunkBuffer(
        ttsId: string,
        type: SyncedPostTypeEnum,
        chunkIndex: number,
        buffer: Buffer
    ): Promise<TextToSpeechDocument> {
        const ttsRecord = await this.textToSpeechRepository.findById(ttsId);
        if (!ttsRecord) throw new NotFoundException({ translate: 'error.text_to_speech.not_found' });

        const fileName = `${UPLOAD_TYPE_ENUM.TEXT_TO_SPEECH}/${ttsId}-${type}-${ttsRecord.voiceAccent}-${chunkIndex}.wav`;
        const { blobName } = await this.storageService.uploadFile({
            file: buffer,
            fileName,
            mimetype: 'audio/wav'
        });

        return this.appendChunk(ttsRecord, type, chunkIndex, blobName);
    }

    private async appendChunk(
        ttsRecord: TextToSpeechDocument,
        type: SyncedPostTypeEnum,
        chunkIndex: number,
        blobName: string
    ): Promise<TextToSpeechDocument> {
        const config = POST_TYPE_CONFIG[type];
        const currentChunks = ttsRecord[config.audioField] as AudioChunk[];
        const totalChunks = ttsRecord[config.totalField] as number;

        if (currentChunks.some((c) => c.index === chunkIndex)) {
            this.logger.warn(`Duplicate chunk ${chunkIndex} for ${String(ttsRecord._id)}. Skipping.`);
            return ttsRecord;
        }

        const updatedRecord = await this.textToSpeechRepository.findOneAndUpdate({
            where: { _id: ttsRecord._id },
            data: { $push: { [config.audioField]: { index: chunkIndex, blobName } } },
            options: { new: true }
        });

        const updatedChunks = updatedRecord[config.audioField] as AudioChunk[];
        if (updatedChunks.length >= totalChunks) {
            await this.textToSpeechRepository.findByIdAndUpdate(String(ttsRecord._id), {
                $set: { [config.statusField]: TtsStatusEnum.COMPLETED }
            });
            this.logger.log(`COMPLETED synthesis for [${type}] - TTS: ${String(ttsRecord._id)}`);
        }

        return updatedRecord;
    }

    async getTtsById(ttsId: string): Promise<TextToSpeechDocument> {
        const tts = await this.textToSpeechRepository.findById(ttsId);
        if (!tts) throw new NotFoundException({ translate: 'error.text_to_speech.not_found' });

        const sortChunks = (chunks: AudioChunk[]) => chunks?.toSorted((a, b) => a.index - b.index);
        if (tts.titleAudioChunks) sortChunks(tts.titleAudioChunks);
        if (tts.contentAudioChunks) sortChunks(tts.contentAudioChunks);

        return tts;
    }

    async retry(ttsId: string): Promise<TextToSpeechDocument> {
        const tts = await this.textToSpeechRepository.findById(ttsId);
        if (!tts) throw new NotFoundException({ translate: 'error.text_to_speech.not_found' });

        if (tts.titleStatus === TtsStatusEnum.PROCESSING || tts.contentStatus === TtsStatusEnum.PROCESSING) {
            throw new BadRequestException({ translate: 'error.text_to_speech.processing' });
        }

        if (tts.titleStatus === TtsStatusEnum.COMPLETED && tts.contentStatus === TtsStatusEnum.COMPLETED) {
            throw new BadRequestException({ translate: 'error.text_to_speech.completed' });
        }

        const post = await this.postRepository.findOneOrFail({ where: { _id: tts.postId } });

        this.logger.log(`Retrying synthesis for TTS: ${ttsId}`);
        await this.syncMissingTypes(tts, post, true);

        return this.textToSpeechRepository.findById(ttsId);
    }

    async deleteByPostId(postId: string): Promise<void> {
        await this.textToSpeechRepository.deleteByPostId(postId);
    }

    private getMissingChunkIndices(existingChunks: AudioChunk[], totalChunks: number): number[] {
        if (!totalChunks || totalChunks === 0) return [];

        const existingIndices = new Set(existingChunks.map((c) => c.index));
        const missing: number[] = [];

        for (let i = 0; i < totalChunks; i++) {
            if (!existingIndices.has(i)) {
                missing.push(i);
            }
        }
        return missing;
    }

    private async dispatchSynthesisJob(
        ttsRecord: TextToSpeechDocument,
        post: PostDocument,
        type: SyncedPostTypeEnum,
        options: { isFullRun: boolean; targetIndices?: number[] }
    ): Promise<void> {
        const config = POST_TYPE_CONFIG[type];
        const text = post[config.sourceField as keyof PostDocument] as string;

        if (!text) return;
        const chunks = TextUtil.chunkText(text, this.MAX_CHUNK_LENGTH);
        this.logger.debug(`1. Chunking text: ${text} -> ${chunks}`);
        const totalChunks = chunks.length;

        await this.setSynthesisStatus(String(ttsRecord._id), config, totalChunks, options.isFullRun);
        const jobsToEnqueue = this.buildJobsToEnqueue(chunks, options);
        this.logger.log(`Enqueueing ${jobsToEnqueue.length} chunks for [${type}] (Total: ${totalChunks})`);

        const bulkJobs = this.buildBulkJobs(ttsRecord, type, totalChunks, jobsToEnqueue);
        if (bulkJobs.length > 0) {
            await this.ttsQueue.addBulk(bulkJobs);
        }
    }

    private async setSynthesisStatus(
        ttsId: string,
        config: (typeof POST_TYPE_CONFIG)[SyncedPostTypeEnum],
        totalChunks: number,
        isFullRun: boolean
    ): Promise<void> {
        const statusUpdate = isFullRun
            ? {
                  [config.statusField]: TtsStatusEnum.PROCESSING,
                  [config.totalField]: totalChunks,
                  [config.audioField]: []
              }
            : { [config.statusField]: TtsStatusEnum.PROCESSING };

        await this.textToSpeechRepository.findByIdAndUpdate(ttsId, { $set: statusUpdate });
    }

    private buildJobsToEnqueue(
        chunks: string[],
        options: { isFullRun: boolean; targetIndices?: number[] }
    ): Array<{ index: number; text: string }> {
        const mapped = chunks.map((chunkText, index) => ({ index, text: chunkText }));
        if (options.isFullRun) {
            return mapped;
        }
        if (options.targetIndices && options.targetIndices?.length > 0) {
            return mapped.filter((item) => options.targetIndices.includes(item.index));
        }
        return [];
    }

    private buildBulkJobs(
        ttsRecord: TextToSpeechDocument,
        type: SyncedPostTypeEnum,
        totalChunks: number,
        jobs: Array<{ index: number; text: string }>
    ) {
        return jobs.map((item) => ({
            name: SYNTHESIZE_PROCESS,
            data: {
                ttsId: String(ttsRecord._id),
                text: item.text,
                voiceCode: ttsRecord.voiceCode,
                type,
                chunkIndex: item.index,
                totalChunks
            },
            opts: {
                priority: type === SyncedPostTypeEnum.TITLE ? 1 : 5
            }
        }));
    }
}

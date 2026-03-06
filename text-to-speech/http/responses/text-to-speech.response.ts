import { Exclude } from 'class-transformer';
import { SyncedPostTypeEnum } from '~text-to-speech/enums/synced-post-type.enum';
import { TtsStatusEnum } from '~text-to-speech/enums/tts-status.enum';

export class AudioChunkResponse {
    index: number;
    fileUrl: string;
}

export class TextToSpeechResponse {
    _id: string;

    postId: string;

    voiceAccent: string;

    /**
     * Status of TTS synthesis:
     * - 'pending': Just created, waiting to start
     * - 'processing': Synthesis in progress, frontend should poll
     * - 'completed': All audio files ready
     */
    status: TtsStatusEnum;

    /**
     * Ordered array of title audio URLs for sequential playback
     * Frontend should play these in order using onEnded events
     */
    titleUrls: AudioChunkResponse[];

    /**
     * Ordered array of content audio URLs for sequential playback
     * Frontend should play these in order using onEnded events
     */
    contentUrls: AudioChunkResponse[];

    syncedPostTypes: SyncedPostTypeEnum[];

    @Exclude()
    voiceCode: string;

    createdAt: Date;

    updatedAt: Date;

    titleStatus: TtsStatusEnum;

    contentStatus: TtsStatusEnum;

    titleTotalChunks: number;

    contentTotalChunks: number;
}

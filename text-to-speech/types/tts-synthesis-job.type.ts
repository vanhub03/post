import { SyncedPostTypeEnum } from '~text-to-speech/enums/synced-post-type.enum';

export type TtsSynthesisJobPayload = {
    ttsId: string;
    text: string;
    voiceCode: string;
    type: SyncedPostTypeEnum;
    chunkIndex: number;
    totalChunks: number;
};

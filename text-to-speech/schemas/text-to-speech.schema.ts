import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document } from 'mongoose';
import { TtsStatusEnum } from '~text-to-speech/enums/tts-status.enum';
import { VoiceAccentEnum } from '~text-to-speech/enums/voice-accent.enum';

export type TextToSpeechDocument = TextToSpeech & Document;

/**
 * Sub-schema for audio chunk storage
 */
@Schema({ _id: false })
export class AudioChunk {
    @Prop({ type: Number, required: true })
    index: number;

    @Prop({ type: String, required: true })
    blobName: string;
}

export const AudioChunkSchema = SchemaFactory.createForClass(AudioChunk);

@Schema({
    timestamps: true
})
export class TextToSpeech {
    @Prop({
        type: String,
        required: true,
        index: true
    })
    postId: string;

    @Prop({
        type: String,
        enum: VoiceAccentEnum,
        required: true,
        index: true
    })
    voiceAccent: VoiceAccentEnum;

    @Prop({
        type: String,
        required: true
    })
    voiceCode: string;

    @Prop({ type: String, enum: TtsStatusEnum, default: TtsStatusEnum.PENDING })
    titleStatus: TtsStatusEnum;

    @Prop({ type: String, enum: TtsStatusEnum, default: TtsStatusEnum.PENDING })
    contentStatus: TtsStatusEnum;

    // Chunked audio storage
    @Prop({ type: [AudioChunkSchema], default: [] })
    titleAudioChunks: AudioChunk[];

    @Prop({ type: [AudioChunkSchema], default: [] })
    contentAudioChunks: AudioChunk[];

    @Prop({ type: Number, default: 0 })
    titleTotalChunks: number;

    @Prop({ type: Number, default: 0 })
    contentTotalChunks: number;
}

export const TextToSpeechSchema = SchemaFactory.createForClass(TextToSpeech);

TextToSpeechSchema.index({ postId: 1, voiceAccent: 1 }, { unique: true });

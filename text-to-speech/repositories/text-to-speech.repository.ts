import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, UpdateQuery } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { TextToSpeech, TextToSpeechDocument } from '~text-to-speech/schemas/text-to-speech.schema';
import { VoiceAccentEnum, VOICE_CHOICE_MAP } from '~text-to-speech/enums/voice-accent.enum';

@Injectable()
export class TextToSpeechRepository extends BaseRepository<TextToSpeechDocument> {
    constructor(@InjectModel(TextToSpeech.name) private textToSpeechModel: Model<TextToSpeechDocument>) {
        super(textToSpeechModel);
    }

    async findByPostIdAndVoiceAccent(postId: string, voiceAccent: string): Promise<TextToSpeechDocument | null> {
        return this.findOne({
            where: { postId, voiceAccent }
        });
    }

    /**
     * Atomically find or create a TTS record (prevents race conditions)
     */
    async findOrCreate(postId: string, voiceAccent: VoiceAccentEnum): Promise<TextToSpeechDocument> {
        const voiceCode = VOICE_CHOICE_MAP[voiceAccent];
        return this.textToSpeechModel.findOneAndUpdate(
            { postId, voiceAccent },
            { $setOnInsert: { postId, voiceAccent, voiceCode, syncedPostTypes: [] } },
            { upsert: true, new: true }
        );
    }

    async findById(id: string): Promise<TextToSpeechDocument | null> {
        return this.findOne({
            where: { _id: id }
        });
    }

    async findByIdAndUpdate(id: string, data: UpdateQuery<TextToSpeechDocument>): Promise<TextToSpeechDocument> {
        return this.findOneAndUpdate({
            where: { _id: id },
            data
        });
    }

    async deleteByPostId(postId: string): Promise<{ deletedCount: number }> {
        return this.deleteMany({
            where: { postId }
        });
    }

    async create(data: UpdateQuery<TextToSpeechDocument>): Promise<TextToSpeechDocument> {
        return this.createOne({
            data
        });
    }
}

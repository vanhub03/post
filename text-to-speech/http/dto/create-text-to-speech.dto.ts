import { IsMongoId, IsEnum } from 'class-validator';
import { VoiceAccentEnum } from '~text-to-speech/enums/voice-accent.enum';
import { IsNotEmpty } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';

export class CreateTextToSpeechDto {
    @IsMongoId()
    @IsNotEmpty()
    @ApiProperty({
        description: 'The post ID to create the text to speech for'
    })
    postId: string;

    @IsEnum(VoiceAccentEnum)
    @IsNotEmpty()
    @ApiProperty({
        enum: VoiceAccentEnum,
        description: 'The voice accent to use for the text to speech'
    })
    voiceAccent: VoiceAccentEnum;
}

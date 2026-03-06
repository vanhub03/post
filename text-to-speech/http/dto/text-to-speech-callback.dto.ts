import { IsString } from 'class-validator';

/**
 * FPT.AI TTS Callback DTO
 * Success: { "message": "async_link", "success": "true" }
 * Failed: { "message": "error_message", "success": "false" }
 */
export class TextToSpeechCallbackDto {
    @IsString()
    message: string;

    @IsString()
    success: string;
}

import {
    Controller,
    Post,
    Body,
    Param,
    Get,
    HttpCode,
    HttpStatus,
    NotFoundException,
    Inject,
    forwardRef,
    Logger
} from '@nestjs/common';
import { TextToSpeechService } from '~text-to-speech/services/text-to-speech.service';
import { CreateTextToSpeechDto } from '~text-to-speech/http/dto/create-text-to-speech.dto';
import { TextToSpeechCallbackDto } from '~text-to-speech/http/dto/text-to-speech-callback.dto';
import { AudioChunkResponse, TextToSpeechResponse } from '~text-to-speech/http/responses/text-to-speech.response';
import { PostsService } from '~posts/services/posts.service';
import { PostStatusEnum } from '~posts/enums/post-status.enum';
import { SyncedPostTypeEnum } from '~text-to-speech/enums/synced-post-type.enum';
import { getFileUrl } from '~storage/helpers/get-file-url.helper';
import { TextToSpeechDocument, AudioChunk } from '~text-to-speech/schemas/text-to-speech.schema';
import { TtsStatusEnum } from '~text-to-speech/enums/tts-status.enum';
import { ApiBody, ApiParam } from '@nestjs/swagger';

@Controller('text-to-speech')
export class TextToSpeechController {
    private readonly logger = new Logger(TextToSpeechController.name);

    constructor(
        private readonly textToSpeechService: TextToSpeechService,
        @Inject(forwardRef(() => PostsService))
        private readonly postsService: PostsService
    ) {}

    /**
     * Create or get TTS for a post
     * POST /api/text-to-speech
     * Request body: { postId: string, voiceAccent: 'north' | 'central' | 'south' }
     */
    @Post()
    @ApiBody({ type: CreateTextToSpeechDto })
    @HttpCode(HttpStatus.OK)
    async createOrGetTts(@Body() dto: CreateTextToSpeechDto): Promise<TextToSpeechResponse> {
        const post = await this.postsService.findOne({
            where: { _id: dto.postId, status: PostStatusEnum.PUBLISHED }
        });

        if (!post) {
            throw new NotFoundException({
                translate: 'error.post.not_found'
            });
        }

        const ttsRecord = await this.textToSpeechService.createOrGetTts(post, dto.voiceAccent);

        return await this.mapToResponse(ttsRecord);
    }

    /**
     * Callback endpoint for FPT.AI TTS completion
     * POST /api/text-to-speech/callback/:textToSpeechId/:type/:chunkIndex
     * Body: { "message": "async_link", "success": "true" } or { "message": "error_message", "success": "false" }
     */
    @Post('callback/:textToSpeechId/:type/:chunkIndex')
    @HttpCode(HttpStatus.OK)
    async handleTtsCallback(
        @Param('textToSpeechId') textToSpeechId: string,
        @Param('type') type: string,
        @Param('chunkIndex') chunkIndex: string,
        @Body() dto: TextToSpeechCallbackDto
    ): Promise<{ success: boolean; message: string }> {
        if (dto.success === 'false') {
            this.logger.error(
                `TTS callback failed for ${textToSpeechId} (${type}, chunk ${chunkIndex}): ${dto.message}`
            );
            return { success: false, message: `TTS processing failed: ${dto.message}` };
        }

        await this.textToSpeechService.handleCallback(
            textToSpeechId,
            dto.message,
            type as SyncedPostTypeEnum,
            parseInt(chunkIndex, 10)
        );

        return { success: true, message: 'Callback processed successfully' };
    }

    /**
     * Get TTS by ID
     * GET /api/text-to-speech/:id
     */
    @Get(':id')
    @ApiParam({ name: 'id', required: true, description: 'TTS ID' })
    @HttpCode(HttpStatus.OK)
    async getTtsById(@Param('id') id: string): Promise<TextToSpeechResponse> {
        const tts = await this.textToSpeechService.getTtsById(id);
        return await this.mapToResponse(tts);
    }

    /**
     * Retry TTS synthesis (only sync missing types)
     * POST /api/text-to-speech/:id/retry
     */
    @Post(':id/retry')
    @ApiParam({ name: 'id', required: true, description: 'TTS ID' })
    @HttpCode(HttpStatus.OK)
    async retry(@Param('id') id: string): Promise<TextToSpeechResponse> {
        const tts = await this.textToSpeechService.retry(id);
        return await this.mapToResponse(tts);
    }

    /**
     * Map audio chunks to ordered URL array
     */
    private async mapChunksToUrls(chunks: AudioChunk[] | undefined): Promise<AudioChunkResponse[]> {
        if (!chunks || chunks.length === 0) {
            return [];
        }
        // Chunks should already be sorted by service, but ensure order
        const sortedChunks = [...chunks].sort((a, b) => a.index - b.index);
        return Promise.all(
            sortedChunks.map(async (chunk) => {
                const fileUrl = await getFileUrl(chunk.blobName);
                return {
                    index: chunk.index,
                    fileUrl
                };
            })
        );
    }

    private async mapToResponse(tts: TextToSpeechDocument): Promise<TextToSpeechResponse> {
        const response = new TextToSpeechResponse();
        response._id = String(tts._id);
        response.postId = tts.postId;
        response.voiceAccent = tts.voiceAccent;

        const sortedTitleChunks = tts.titleAudioChunks?.toSorted((a, b) => a.index - b.index) || [];
        const sortedContentChunks = tts.contentAudioChunks?.toSorted((a, b) => a.index - b.index) || [];

        response.titleUrls = await this.mapChunksToUrls(sortedTitleChunks);

        if (tts.titleStatus === TtsStatusEnum.COMPLETED) {
            response.contentUrls = await this.mapChunksToUrls(sortedContentChunks);
        } else {
            response.contentUrls = [];
        }

        response.titleStatus = tts.titleStatus;
        response.contentStatus = tts.contentStatus;
        response.titleTotalChunks = tts.titleTotalChunks;
        response.contentTotalChunks = tts.contentTotalChunks;

        return response;
    }
}

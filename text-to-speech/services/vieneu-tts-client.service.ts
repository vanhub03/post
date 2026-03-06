import { Injectable, InternalServerErrorException, Logger } from '@nestjs/common';
import axios, { AxiosInstance } from 'axios';
import { vieNeuTtsConfig } from '~config/vieneu-tts.config';
import { VoiceAccentEnum, VOICE_CHOICE_MAP } from '~text-to-speech/enums/voice-accent.enum';

@Injectable()
export class VieNeuTtsClientService {
    private readonly logger = new Logger(VieNeuTtsClientService.name);
    private readonly axiosInstance: AxiosInstance;
    private readonly validVoiceCodes = new Set(Object.values(VOICE_CHOICE_MAP));

    constructor() {
        this.validateConfig();
        this.axiosInstance = axios.create({
            baseURL: vieNeuTtsConfig.baseUrl,
            timeout: vieNeuTtsConfig.requestTimeout || 300000,
            headers: this.getAuthHeaders(),
            auth: {
                username: vieNeuTtsConfig.basicUser,
                password: vieNeuTtsConfig.basicPass
            }
        });
    }

    private validateConfig(): void {
        if (!vieNeuTtsConfig.baseUrl) {
            this.logger.error('Configuration Error: VIE_NEU_TTS_BASE_URL is missing');
            throw new InternalServerErrorException({ translate: 'error.text_to_speech.missing' });
        }
    }

    private getAuthHeaders(): Record<string, string> {
        const headers: Record<string, string> = {
            'Content-Type': 'application/json',
            Accept: 'application/json, text/event-stream'
        };
        if (vieNeuTtsConfig.clientId && vieNeuTtsConfig.clientSecret) {
            headers['CF-Access-Client-Id'] = vieNeuTtsConfig.clientId;
            headers['CF-Access-Client-Secret'] = vieNeuTtsConfig.clientSecret;
        }
        return headers;
    }

    /**
     * @param text text to gen tts
     * @param voiceAccent Key enum ('north', 'south', 'central')
     */
    async synthesize(text: string, voiceAccent: string): Promise<Buffer> {
        try {
            const voiceFromMap = VOICE_CHOICE_MAP[voiceAccent as VoiceAccentEnum];
            const mappedVoice =
                voiceFromMap ||
                (this.validVoiceCodes.has(voiceAccent) ? voiceAccent : VOICE_CHOICE_MAP[VoiceAccentEnum.NORTH]);

            this.logger.debug(`1. Init TTS Job: ${mappedVoice} (Input: ${voiceAccent})`);

            const payload = {
                data: [text, mappedVoice, null, '', null, 'Standard (Một lần)', false, 1, null, '', 1.0, 512]
            };

            const initResp = await this.axiosInstance.post('/gradio_api/call/synthesize_speech', payload);

            const eventId = initResp.data?.event_id;
            if (!eventId) {
                this.logger.error('Failed to retrieve event_id from Gradio API response');
                throw new InternalServerErrorException({ translate: 'error.text_to_speech.not_found_event_id' });
            }

            const audioDownloadUrl = await this.streamAndGetLink(eventId);

            this.logger.debug(`3. Downloading audio...`);
            const fileResponse = await this.axiosInstance.get(audioDownloadUrl, {
                responseType: 'arraybuffer',
                baseURL: undefined
            });

            return Buffer.from(fileResponse.data);
        } catch (error: any) {
            this.handleError(error);
            throw error;
        }
    }

    private async streamAndGetLink(eventId: string): Promise<string> {
        const url = `/gradio_api/call/synthesize_speech/${eventId}`;
        const response = await this.axiosInstance.get(url, {
            responseType: 'stream'
        });

        return new Promise((resolve, reject) => {
            const stream = response.data;
            let buffer = '';

            const streamTimeout = setTimeout(() => {
                stream.destroy();
                this.logger.error('Stream timeout: No audio URL received within 60s');
                reject(new Error('Stream timeout: No audio URL received within 60s'));
            }, 60000);

            stream.on('data', (chunk: Buffer) => {
                buffer += chunk.toString();
                const audioUrl = this.tryParseAudioUrl(buffer);
                if (audioUrl) {
                    clearTimeout(streamTimeout);
                    stream.destroy();
                    resolve(audioUrl);
                }
            });

            stream.on('end', () => {
                clearTimeout(streamTimeout);
                this.logger.error('Stream ended but no audio URL found');
                reject(new Error('Stream ended but no audio URL found'));
            });

            stream.on('error', (err: any) => {
                clearTimeout(streamTimeout);
                this.logger.error(`Stream error: ${err.message}`);
                reject(new Error(`Stream error: ${err.message}`));
            });
        });
    }

    private tryParseAudioUrl(buffer: string): string | null {
        if (!buffer.includes('event: complete')) return null;

        try {
            const lines = buffer.split('\n');
            let isCompleteEvent = false;
            for (const line of lines) {
                if (line.startsWith('event: complete')) isCompleteEvent = true;
                if (isCompleteEvent && line.startsWith('data: ')) {
                    const jsonStr = line.replace('data: ', '').trim();
                    const jsonData = JSON.parse(jsonStr);
                    if (jsonData && jsonData[0] && jsonData[0].url) {
                        return jsonData[0].url;
                    }
                }
            }
        } catch {
            // Ignore parsing errors on partial chunks
        }
        return null;
    }

    private handleError(error: any) {
        const status = error.response?.status;
        let msg = error.message;
        if (error.response?.data && !Buffer.isBuffer(error.response.data)) {
            msg = JSON.stringify(error.response.data);
        }
        this.logger.error(`TTS Process Failed [${status}]: ${msg}`);
        throw new InternalServerErrorException({ translate: 'error.text_to_speech.synthesis_failed' });
    }
}

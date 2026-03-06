export enum VoiceAccentEnum {
    NORTH = 'north',
    CENTRAL = 'central',
    SOUTH = 'south'
}

export const VOICE_CHOICE_MAP: Record<VoiceAccentEnum, string> = {
    [VoiceAccentEnum.NORTH]: 'Tuyên (nam miền Bắc)',
    [VoiceAccentEnum.CENTRAL]: 'Đoan (nữ miền Nam)',
    [VoiceAccentEnum.SOUTH]: 'Vĩnh (nam miền Nam)'
};

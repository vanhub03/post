export class TextUtil {
    // =====================================================
    // PUBLIC API
    // =====================================================

    static chunkText(text: string, maxLength: number = 300): string[] {
        if (!text || text.trim().length === 0) return [];

        const cleanText = this.normalizeText(text);
        if (cleanText.length <= maxLength) return [cleanText];

        // Protect dots inside thousand numbers / digit-dot-digit so splitter won't break them
        const DOT = '__DOT__';
        let protectedText = cleanText;

        protectedText = protectedText.replace(/\b(\d{1,3})(\.\d{3})+\b/g, (m) => m.replace(/\./g, DOT));
        protectedText = protectedText.replace(/(\d)\.(\d)/g, `$1${DOT}$2`);

        const rawSentences = protectedText.match(/[^.!?;\n]+[.!?;\n]*|.+/g) || [protectedText];

        const chunks: string[] = [];
        let currentChunk = '';

        for (const sentence of rawSentences) {
            const restoredSentence = sentence.replace(new RegExp(DOT, 'g'), '.');
            const trimmedSentence = restoredSentence.trim();
            if (!trimmedSentence) continue;

            if (currentChunk.length + trimmedSentence.length + 1 <= maxLength) {
                currentChunk += (currentChunk.length > 0 ? ' ' : '') + trimmedSentence;
            } else {
                if (currentChunk.length > 0) chunks.push(currentChunk);
                currentChunk = this.processNextSentence(chunks, trimmedSentence, maxLength);
            }
        }

        if (currentChunk.length > 0) chunks.push(currentChunk);
        return chunks;
    }

    private static processNextSentence(chunks: string[], sentence: string, maxLength: number): string {
        if (sentence.length > maxLength) {
            const subChunks = this.splitLongSentence(sentence, maxLength);
            chunks.push(...subChunks.slice(0, -1));
            return subChunks[subChunks.length - 1];
        }
        return sentence;
    }

    private static splitLongSentence(text: string, maxLength: number): string[] {
        const chunks: string[] = [];
        let remaining = text;
        while (remaining.length > maxLength) {
            let splitIndex = remaining.lastIndexOf(',', maxLength);
            if (splitIndex === -1 || splitIndex < maxLength * 0.5) splitIndex = remaining.lastIndexOf(' ', maxLength);
            if (splitIndex === -1) splitIndex = maxLength;

            chunks.push(remaining.substring(0, splitIndex).trim());
            remaining = remaining.substring(splitIndex).trim();
        }
        if (remaining.length > 0) chunks.push(remaining);
        return chunks;
    }

    static normalizeText(text: string): string {
        if (!text) return '';

        let t = text.normalize('NFC');
        t = this.removeUrlsAndEmails(t);

        const runs = this.splitRunsByLanguage(t);

        let out = runs
            .map((r) => {
                if (r.lang === 'vi') {
                    let v = r.value;
                    v = this.normalizePunctuation(v);
                    v = this.expandAbbreviations(v);
                    v = this.expandSymbols(v);
                    // v = this.normalizeNumbers(v);
                    v = this.expandUnits(v);
                    v = this.fixSentenceSpacing(v);
                    return v;
                }
                return r.value;
            })
            .join('');

        // GLOBAL
        out = this.normalizeNumbers(out);
        out = this.normalizeSlashDateFractionGlobally(out);
        out = this.normalizeMoneyToWordsGlobally(out);

        // NEW: convert thousand-dot numbers everywhere (10.005 -> mười nghìn lẻ năm)
        out = this.normalizeThousandDotNumbersGlobally(out);

        // cleanup
        out = out.replace(/(\d)\.\s*,\s*(\d)/g, '$1.$2');
        out = out.replace(/\r\n?/g, '\n');
        out = out.replace(/[ \t]+/g, ' ');
        out = out
            .split('\n')
            .map((line) => line.trim())
            .join('\n');
        out = out.replace(/\n{3,}/g, '\n\n');

        return out.trim().toLowerCase();
    }

    // =====================================================
    // RUN DETECTION
    // =====================================================

    private static splitRunsByLanguage(text: string): Array<{ lang: 'vi' | 'en'; value: string }> {
        const parts = text.split(/(\s+|[!?;:()"'“”‘’[\]{}])/);
        const runs: Array<{ lang: 'vi' | 'en'; value: string }> = [];

        let buf = '';
        let lang: 'vi' | 'en' = 'vi';

        const flush = () => {
            if (buf) runs.push({ lang, value: buf });
            buf = '';
        };

        for (const p of parts) {
            if (!p) continue;

            if (/^\s+$/.test(p) || /^[!?;:()"'“”‘’[\]{}]$/.test(p)) {
                buf += p;
                continue;
            }

            const detected = this.detectLang(p) ?? lang;
            if (detected !== lang) {
                flush();
                lang = detected;
            }
            buf += p;
        }

        flush();
        return runs;
    }

    private static detectLang(token: string): 'vi' | 'en' | null {
        if (/[àáạảãâầấậẩẫăằắặẳẵèéẹẻẽêềếệểễìíịỉĩòóọỏõôồốộổỗơờớợởỡùúụủũưừứựửữỳýỵỷỹđ]/i.test(token)) {
            return 'vi';
        }
        if (/^[a-z0-9._\-/]+$/i.test(token)) return 'en';
        return null;
    }

    // =====================================================
    // VI NORMALIZATION
    // =====================================================

    private static removeUrlsAndEmails(text: string): string {
        return text
            .replace(/\bhttps?:\/\/\S+/gi, ' ')
            .replace(/\bwww\.\S+/gi, ' ')
            .replace(/\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b/gi, ' ');
    }

    private static normalizePunctuation(text: string): string {
        let t = text.replace(/[–—]/g, '-');

        const DOT = '__DOT__';
        const COMMA = '__COMMA__';

        t = t.replace(/\b(\d{1,3})(\.\d{3})+\b/g, (m) => m.replace(/\./g, DOT));
        t = t.replace(/(\d)\.(\d)/g, `$1${DOT}$2`);
        t = t.replace(/(\d),(\d)/g, `$1${COMMA}$2`);

        t = t.replace(/…/g, '...');
        t = t.replace(/\.\.\./g, ',');

        t = t.replace(/[ \t]{0,8}([;:!?])[ \t]{0,8}/g, '$1 ');
        t = t.replace(/[ \t]{0,8},[ \t]{0,8}/g, ', ');

        // Only fix missing space after '.' when next char is a LETTER
        t = t.replace(/\.([A-Za-zÀ-ỹ])/g, '. $1');

        t = t.replace(new RegExp(DOT, 'g'), '.');
        t = t.replace(new RegExp(COMMA, 'g'), ',');

        return t.replace(/[ \t]{2,}/g, ' ');
    }

    private static expandAbbreviations(text: string): string {
        return text
            .replace(/\bapi\b/gi, 'ây pi ai')
            .replace(/\bai\b/gi, 'ây ai')
            .replace(/\bgpu\b/gi, 'di pi u')
            .replace(/\bvn\b/gi, 'việt nam');
    }

    private static expandSymbols(text: string): string {
        return text
            .replace(/%/g, ' phần trăm')
            .replace(/\+/g, ' cộng ')
            .replace(/@/g, ' a còng ')
            .replace(/[ \t]{1,5}-[ \t]{1,5}/g, ', ');
    }

    private static normalizeNumbers(text: string): string {
        let t = text;

        t = t.replace(/\b(\d+),(\d+)\b/g, '$1 phẩy $2');
        t = t.replace(/\b(\d+)\s*[kK]\b/g, '$1 nghìn');
        t = t.replace(/\b(\d+)\s*(tr|TR)\b/g, '$1 triệu');
        t = t.replace(/\b(\d+)[ \t]{0,3}-[ \t]{0,3}(\d+)\b/g, '$1 đến $2');

        t = t.replace(/\b([01]?\d|2[0-3]):\s*([0-5]\d)(?:\s*(AM|PM|SA|CH))?\b/gi, (match, h, m, suffix) => {
            const hour = parseInt(h, 10);

            const minutePart = m === '00' ? '' : ` ${m}`;

            if (!suffix) {
                return `${h} giờ${minutePart}`;
            }

            const s = suffix.toUpperCase();

            if (s === 'PM' || s === 'CH') {
                if (hour === 12) return `12 giờ${minutePart} trưa`;
                return `${h} giờ${minutePart} chiều`;
            }

            if (s === 'AM' || s === 'SA') {
                if (hour === 12) return `12 giờ${minutePart} đêm`;
                if (hour === 0) return `0 giờ${minutePart} sáng`;
                return `${h} giờ${minutePart} sáng`;
            }

            return match;
        });

        return t;
    }

    private static expandUnits(text: string): string {
        let t = text.replace(/(\d)(kg|km|cm|mm|m2|m3|m|g)\b/gi, '$1 $2');
        const num = String.raw`(\d+(?:\s*phẩy\s*\d+)?)`;

        t = t.replace(new RegExp(`${num}\\s*kg\\b`, 'gi'), '$1 ki lô gam');
        t = t.replace(new RegExp(`${num}\\s*g\\b`, 'gi'), '$1 gam');
        t = t.replace(new RegExp(`${num}\\s*cm\\b`, 'gi'), '$1 xăng ti mét');
        t = t.replace(new RegExp(`${num}\\s*mm\\b`, 'gi'), '$1 mi li mét');
        t = t.replace(new RegExp(`${num}\\s*m\\b`, 'gi'), '$1 mét');

        return t;
    }

    private static fixSentenceSpacing(text: string): string {
        return text.replace(/([!?])([^\s])/g, '$1 $2');
    }

    // =====================================================
    // GLOBAL SLASH / DATE / FRACTION
    // =====================================================

    private static normalizeSlashDateFractionGlobally(text: string): string {
        let t = text;

        t = t.replace(/\b(ngày)\s+(0?[1-9]|[12]\d|3[01])\/(0?[1-9]|1[0-2])\/(\d{4})\b/gi, '$1 $2 tháng $3 năm $4');

        t = t.replace(/\b(0?[1-9]|[12]\d|3[01])\/(0?[1-9]|1[0-2])\/(\d{4})\b/g, 'ngày $1 tháng $2 năm $3');

        t = t.replace(/\b(0?[1-9]|[12]\d|3[01])\s*\/\s*(0?[1-9]|1[0-2])\b/g, (match, d, m) => {
            return Number(d) > 12 ? `${d} tháng ${m}` : `${d} trên ${m}`;
        });

        t = t.replace(/[ \t]{1,5}\/[ \t]{1,5}/g, ' chia ');
        t = t.replace(/\b(\d{1,12})\s*\/\s*(\d{1,12})\b/g, '$1 trên $2');
        t = t.replace(/([A-Za-zÀ-ỹ])\/([A-Za-zÀ-ỹ])/g, '$1 trên $2');

        return t;
    }

    // =====================================================
    // GLOBAL MONEY
    // =====================================================

    private static normalizeMoneyToWordsGlobally(text: string): string {
        let t = text
            .replace(/₫/g, ' đồng')
            .replace(/\bvnđ\b/gi, ' đồng')
            .replace(/\bvnd\b/gi, ' đồng');

        t = t.replace(/\b([\d.]{1,15})[ \t]{0,3}[-–][ \t]{0,3}([\d.]{1,15})[ \t]{1,3}đồng\b/gi, (match, a, b) => {
            const aw = this.numberToVietnameseWords(Number(String(a).replace(/\./g, '')));
            const bw = this.numberToVietnameseWords(Number(String(b).replace(/\./g, '')));
            return `${aw} đến ${bw} đồng`;
        });

        t = t.replace(/\b(\d{1,3}(?:\.\d{3})+|\d+)\s*đồng\b/gi, (match, n) => {
            return `${this.numberToVietnameseWords(Number(String(n).replace(/\./g, '')))} đồng`;
        });

        return t;
    }

    // =====================================================
    // NEW: THOUSAND-DOT NUMBERS -> WORDS
    // =====================================================

    /**
     * Converts plain thousand-dot numbers (not money) to words:
     *  - 10.005 -> mười nghìn lẻ năm
     *  - 1.024 -> một nghìn hai mươi bốn
     *  - 105.564 -> một trăm lẻ năm nghìn năm trăm sáu mươi bốn
     *
     * Does NOT touch versions like v3.0 (not thousand grouping).
     */
    private static normalizeThousandDotNumbersGlobally(text: string): string {
        return text.replace(/\b\d{1,3}(?:\.\d{3})+\b/g, (match) => {
            const n = Number(match.replace(/\./g, ''));
            if (!Number.isFinite(n)) return match;
            return this.numberToVietnameseWords(n);
        });
    }

    // =====================================================
    // NUMBER TO WORDS
    // =====================================================

    private static numberToVietnameseWords(n: number): string {
        if (!Number.isFinite(n) || n < 0) return '';
        if (n === 0) return 'không';

        const groups = this.splitThousands(Math.floor(n));
        const scale = ['', 'nghìn', 'triệu', 'tỷ', 'nghìn tỷ', 'triệu tỷ'];

        const parts: string[] = [];
        for (let i = groups.length - 1; i >= 0; i--) {
            const g = groups[i];
            if (g === 0) continue;

            const full = i !== groups.length - 1;
            const words = this.readGroup(g, full, i === 0);

            if (words) parts.push(words);
            if (scale[i]) parts.push(scale[i]);
        }

        return parts.join(' ').replace(/\s+/g, ' ').trim();
    }

    // ---------- helpers ----------

    private static splitThousands(x: number): number[] {
        const groups: number[] = [];
        while (x > 0) {
            groups.push(x % 1000);
            x = Math.floor(x / 1000);
        }
        return groups;
    }

    private static readGroup(group: number, full: boolean, isLowest: boolean): string {
        // Special: lowest group under 100 after a higher group => omit "không trăm"
        if (isLowest && full && group < 100) return this.readLowGroupAfterHigher(group);
        return this.read3Digits(group, full);
    }

    private static readLowGroupAfterHigher(group: number): string {
        // 005 => "lẻ năm", 024 => "hai mươi bốn"
        if (group < 10) return `lẻ ${this.digitWord(group)}`;
        return this.read2Digits(group);
    }

    private static read3Digits(x: number, full: boolean): string {
        const h = Math.floor(x / 100);
        const two = x % 100;

        const out: string[] = [];
        if (h || full) out.push(this.digitWord(h), 'trăm');

        if (two === 0) return out.join(' ').trim();

        if (two < 10) {
            if (h || full) out.push('lẻ');
            out.push(this.digitWord(two));
            return out.join(' ').trim();
        }

        out.push(this.read2Digits(two));
        return out.join(' ').trim();
    }

    private static read2Digits(x: number): string {
        const t = Math.floor(x / 10);
        const o = x % 10;

        if (t === 1) {
            if (o === 0) return 'mười';
            return `mười ${o === 5 ? 'lăm' : this.digitWord(o)}`;
        }

        const out: string[] = [this.digitWord(t), 'mươi'];
        if (o === 0) return out.join(' ');
        if (o === 1) out.push('mốt');
        else if (o === 5) out.push('lăm');
        else out.push(this.digitWord(o));
        return out.join(' ');
    }

    private static readonly DIGIT_MAP: Record<number, string> = {
        0: 'không',
        1: 'một',
        2: 'hai',
        3: 'ba',
        4: 'bốn',
        5: 'năm',
        6: 'sáu',
        7: 'bảy',
        8: 'tám',
        9: 'chín'
    };

    private static digitWord(d: number): string {
        return this.DIGIT_MAP[d] || '';
    }
}

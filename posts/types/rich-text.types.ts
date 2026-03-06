/**
 * Rich Text Types for Quill Delta JSON format
 * Strongly typed interfaces to avoid using 'any'
 */

/**
 * Represents an embedded image in rich text content
 * @property image - GCS blobName (e.g., "posts/user123/abc.jpg")
 * @property alt - Optional alt text for accessibility
 */
export interface RichTextImageInsert {
    image: string;
    alt?: string;
}

/**
 * Represents an embedded video in rich text content
 * @property video - GCS blobName (e.g., "posts/user123/video.mp4")
 */
export interface RichTextVideoInsert {
    video: string;
}

/**
 * Union type for all possible insert values in a Delta operation
 * - string: Plain text content
 * - RichTextImageInsert: Embedded image
 * - RichTextVideoInsert: Embedded video
 */
export type RichTextInsertValue = string | RichTextImageInsert | RichTextVideoInsert;

/**
 * Text formatting attributes supported by Quill Delta
 * All attributes are optional and combinable
 */
export interface RichTextAttributes {
    /** Bold text */
    bold?: boolean;
    /** Italic text */
    italic?: boolean;
    /** Underlined text */
    underline?: boolean;
    /** Strikethrough text */
    strike?: boolean;
    /** Code formatting */
    code?: boolean;
    /** Hyperlink URL */
    link?: string;
    /** Header level (1-6) */
    header?: 1 | 2 | 3 | 4 | 5 | 6;
    /** List type */
    list?: 'ordered' | 'bullet';
    /** Blockquote */
    blockquote?: boolean;
    /** Code block */
    codeBlock?: boolean;
    /** Text alignment */
    align?: 'left' | 'center' | 'right' | 'justify';
    /** Text color (hex or named) */
    color?: string;
    /** Background color (hex or named) */
    background?: string;
    /** Font size */
    size?: 'small' | 'large' | 'huge' | string;
    /** Font family */
    font?: string;
    /** Indentation level */
    indent?: number;
    /** Script (superscript/subscript) */
    script?: 'super' | 'sub';
}

/**
 * Single Quill Delta operation
 * @property insert - The content to insert (text, image, or video)
 * @property attributes - Optional formatting attributes
 */
export interface RichTextOp {
    insert: RichTextInsertValue;
    attributes?: RichTextAttributes;
}

/**
 * Type guard to check if insert value is an image
 */
export function isRichTextImageInsert(value: RichTextInsertValue): value is RichTextImageInsert {
    return !!value['image'];
}

/**
 * Type guard to check if insert value is a video
 */
export function isRichTextVideoInsert(value: RichTextInsertValue): value is RichTextVideoInsert {
    return !!value['video'];
}

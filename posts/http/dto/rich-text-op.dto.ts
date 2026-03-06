import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import {
    IsString,
    IsNotEmpty,
    IsOptional,
    IsBoolean,
    IsNumber,
    IsIn,
    ValidateNested,
    MaxLength
} from 'class-validator';
import { Type } from 'class-transformer';
import { ContainsUserId } from '~core/validators/blob-name.validator';
import { MAX_BLOB_NAME_LENGTH } from '~core/constants/blob-name.constant';

/**
 * DTO for embedded image in rich text content
 */
export class RichTextImageInsertDto {
    @IsString()
    @IsNotEmpty()
    @ContainsUserId({ message: 'file_upload_not_allowed' })
    @MaxLength(MAX_BLOB_NAME_LENGTH)
    @ApiProperty({ description: 'GCS blobName for image (e.g., posts/user123/image.jpg)' })
    image: string;

    @IsString()
    @IsOptional()
    @MaxLength(500)
    @ApiPropertyOptional({ description: 'Alt text for accessibility' })
    alt?: string;
}

/**
 * DTO for embedded video in rich text content
 */
export class RichTextVideoInsertDto {
    @IsString()
    @IsNotEmpty()
    @ContainsUserId({ message: 'file_upload_not_allowed' })
    @MaxLength(MAX_BLOB_NAME_LENGTH)
    @ApiProperty({ description: 'GCS blobName for video (e.g., posts/user123/video.mp4)' })
    video: string;
}

/**
 * DTO for text formatting attributes in Quill Delta
 */
export class RichTextAttributesDto {
    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Bold text' })
    bold?: boolean;

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Italic text' })
    italic?: boolean;

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Underlined text' })
    underline?: boolean;

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Strikethrough text' })
    strike?: boolean;

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Code formatting' })
    code?: boolean;

    @IsString()
    @IsOptional()
    @MaxLength(2048)
    @ApiPropertyOptional({ description: 'Hyperlink URL' })
    link?: string;

    @IsNumber()
    @IsOptional()
    @IsIn([1, 2, 3, 4, 5, 6])
    @ApiPropertyOptional({ description: 'Header level (1-6)', enum: [1, 2, 3, 4, 5, 6] })
    header?: 1 | 2 | 3 | 4 | 5 | 6;

    @IsString()
    @IsOptional()
    @IsIn(['ordered', 'bullet'])
    @ApiPropertyOptional({ description: 'List type', enum: ['ordered', 'bullet'] })
    list?: 'ordered' | 'bullet';

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Blockquote' })
    blockquote?: boolean;

    @IsBoolean()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Code block' })
    codeBlock?: boolean;

    @IsString()
    @IsOptional()
    @IsIn(['left', 'center', 'right', 'justify'])
    @ApiPropertyOptional({ description: 'Text alignment', enum: ['left', 'center', 'right', 'justify'] })
    align?: 'left' | 'center' | 'right' | 'justify';

    @IsString()
    @IsOptional()
    @MaxLength(20)
    @ApiPropertyOptional({ description: 'Text color (hex or named)' })
    color?: string;

    @IsString()
    @IsOptional()
    @MaxLength(20)
    @ApiPropertyOptional({ description: 'Background color (hex or named)' })
    background?: string;

    @IsNumber()
    @IsOptional()
    @ApiPropertyOptional({ description: 'Indentation level' })
    indent?: number;

    @IsString()
    @IsOptional()
    @IsIn(['super', 'sub'])
    @ApiPropertyOptional({ description: 'Script (superscript/subscript)', enum: ['super', 'sub'] })
    script?: 'super' | 'sub';
}

/**
 * DTO for single Quill Delta operation
 * insert can be: string (text), object with 'image', or object with 'video'
 */
export class RichTextOpDto {
    /**
     * The content to insert
     * Using 'object' type as class-validator doesn't fully support union types
     * Validation is done by custom validator or at service level
     */
    @ApiProperty({
        description: 'Content to insert: string for text, or object with image/video blobName',
        example: 'Hello World'
    })
    insert: string | RichTextImageInsertDto | RichTextVideoInsertDto;

    @ValidateNested()
    @IsOptional()
    @Type(() => RichTextAttributesDto)
    @ApiPropertyOptional({ description: 'Optional formatting attributes', type: RichTextAttributesDto })
    attributes?: RichTextAttributesDto;
}

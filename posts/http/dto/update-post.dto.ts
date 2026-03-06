import { ApiProperty } from '@nestjs/swagger';
import {
    IsString,
    IsNotEmpty,
    IsOptional,
    IsArray,
    ValidateNested,
    IsObject,
    MaxLength,
    ArrayMaxSize,
    IsBoolean,
    IsEnum
} from 'class-validator';
import { AttachmentDto } from './attachment.dto';
import { LocationDto } from './location.dto';
import { Type } from 'class-transformer';
import { ReviewPermissionEnum } from '~posts/enums/review-permission.enum';
import { RichTextOpDto } from './rich-text-op.dto';

export class UpdatePostDto {
    @IsString()
    @ApiProperty({ description: 'Title', required: true })
    @IsNotEmpty()
    @MaxLength(200)
    title: string;

    @IsString()
    @ApiProperty({ description: 'Content', required: true })
    @IsNotEmpty()
    @MaxLength(5000)
    content: string;

    @IsString()
    @ApiProperty({ description: 'Category Id', required: true })
    @IsNotEmpty()
    category: string;

    @IsObject()
    @ValidateNested()
    @IsOptional()
    @ApiProperty({ description: 'Location', required: false, type: LocationDto })
    @Type(() => LocationDto)
    location?: LocationDto;

    @IsArray()
    @IsString({ each: true })
    @IsOptional()
    @ArrayMaxSize(10)
    @ApiProperty({ description: 'Hash Tags', required: false, type: [String] })
    hashTags?: string[];

    @IsArray()
    @IsOptional()
    attachments: AttachmentDto[];

    @IsBoolean()
    @IsOptional()
    @ApiProperty({ description: 'Enable location realtime', required: false })
    enableLocationRealtime?: boolean;

    @IsEnum(ReviewPermissionEnum)
    @IsOptional()
    @ApiProperty({
        description: 'Review permission (EVERYONE, FOLLOWERS, NO_REVIEWS)',
        required: false,
        enum: ReviewPermissionEnum
    })
    reviewPermission?: ReviewPermissionEnum;

    @IsBoolean()
    @IsOptional()
    @ApiProperty({ description: 'Allow post phone number', required: false })
    allowPostPhoneNumber?: boolean;

    /**
     * Rich text content in Quill Delta JSON format
     * Alternative to plain text 'content' field for formatted content
     */
    @IsArray()
    @IsOptional()
    @ValidateNested({ each: true })
    @Type(() => RichTextOpDto)
    @ArrayMaxSize(500)
    @ApiProperty({
        description: 'Rich text content (Quill Delta operations)',
        required: false,
        type: [RichTextOpDto]
    })
    richContent?: RichTextOpDto[];
}

import {
    IsString,
    IsNotEmpty,
    IsOptional,
    IsObject,
    IsArray,
    ValidateNested,
    IsMongoId,
    MaxLength,
    ArrayMaxSize,
    IsBoolean,
    IsEnum
} from 'class-validator';
import { Type } from 'class-transformer';
import { ApiProperty } from '@nestjs/swagger';
import { AttachmentDto } from './attachment.dto';
import { LocationDto } from './location.dto';
import { AttachmentsLimit } from '~core/validators/attachments.validator';
import { ReviewPermissionEnum } from '~posts/enums/review-permission.enum';
import { RichTextOpDto } from './rich-text-op.dto';

export class CreatePostDto {
    @IsString()
    @IsNotEmpty()
    @MaxLength(200)
    @ApiProperty({ description: 'Title', required: true, maxLength: 200 })
    title: string;

    @IsString()
    @IsNotEmpty()
    @MaxLength(5000)
    @ApiProperty({ description: 'Content', required: true, maxLength: 5000 })
    content: string;

    @IsMongoId()
    @IsNotEmpty()
    @ApiProperty({ description: 'Category Id', required: true })
    category: string;

    @IsObject()
    @ValidateNested()
    @IsNotEmpty()
    @ApiProperty({ description: 'Location', required: false, type: LocationDto })
    @Type(() => LocationDto)
    location: LocationDto;

    @IsArray()
    @IsString({ each: true })
    @IsOptional()
    @ArrayMaxSize(10)
    @ApiProperty({ description: 'Hash Tags', required: false, type: [String] })
    hashTags?: string[];

    @IsArray()
    @ValidateNested({ each: true })
    @Type(() => AttachmentDto)
    @IsOptional()
    @AttachmentsLimit(10, 2, { message: 'attachments_exceed_limits' })
    @ApiProperty({ description: 'Attachments (max 10 images, 2 videos)', required: false, type: [AttachmentDto] })
    attachments?: AttachmentDto[];

    @IsBoolean()
    @IsOptional()
    @ApiProperty({ description: 'Enable location realtime', required: true })
    enableLocationRealtime: boolean;

    @IsEnum(ReviewPermissionEnum)
    @IsOptional()
    @ApiProperty({
        description: 'Review permission (EVERYONE, FOLLOWERS, NO_REVIEWS)',
        required: false,
        enum: ReviewPermissionEnum,
        default: ReviewPermissionEnum.EVERYONE
    })
    reviewPermission: ReviewPermissionEnum = ReviewPermissionEnum.EVERYONE;

    @IsBoolean()
    @IsOptional()
    @ApiProperty({ description: 'Allow post phone number', required: false })
    allowPostPhoneNumber: boolean;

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

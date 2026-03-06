import {
    IsNotEmpty,
    IsNumber,
    IsString,
    IsOptional,
    Max,
    Min,
    IsArray,
    ValidateNested,
    MaxLength
} from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { AttachmentDto } from './attachment.dto';
import { AttachmentsLimit } from '~core/validators/attachments.validator';

export class CreateReviewPostDto {
    @IsNumber()
    @IsNotEmpty()
    @Min(1)
    @Max(5)
    @ApiProperty({
        description: 'Rating (1-5)',
        required: true,
        minimum: 1,
        maximum: 5,
        example: 4
    })
    rating: number;

    @IsString()
    @IsOptional()
    @MaxLength(1000)
    @ApiProperty({ description: 'Review content', required: false })
    content?: string;

    @IsArray()
    @ValidateNested({ each: true })
    @Type(() => AttachmentDto)
    @IsOptional()
    @AttachmentsLimit(5, 1, { message: 'attachments_exceed_limits' })
    @ApiProperty({ description: 'Attachments (max 5 images, 1 video)', required: false, type: [AttachmentDto] })
    attachments?: AttachmentDto[];
}

import { IsNumber, IsString, IsOptional, Max, Min, IsArray, ValidateNested, MaxLength } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { Type } from 'class-transformer';
import { AttachmentDto } from './attachment.dto';

export class UpdateReviewPostDto {
    @IsNumber()
    @IsOptional()
    @Min(1)
    @Max(5)
    @ApiProperty({
        description: 'Rating (1-5)',
        required: false,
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
    @ApiProperty({ description: 'Attachments', required: false, type: [AttachmentDto] })
    attachments?: AttachmentDto[];
}

import { ApiProperty } from '@nestjs/swagger';
import { IsMongoId, IsOptional } from 'class-validator';
import { LocationDto } from './location.dto';

export class GetNextPostDto extends LocationDto {
    @IsOptional()
    @IsMongoId()
    @ApiProperty({ description: 'Current post ID (cursor)', required: false })
    currentPostId?: string;
}

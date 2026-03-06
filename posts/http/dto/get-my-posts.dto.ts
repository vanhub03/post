import { ApiProperty } from '@nestjs/swagger';
import { IsString, IsOptional, IsNumber, IsIn } from 'class-validator';
import { Type } from 'class-transformer';
import { Latitude, Longitude } from '~core/validators/coordinates.validator';
import { PostStatusEnum } from '~posts/enums/post-status.enum';

export class GetMyPostsDto {
    @IsString()
    @IsOptional()
    @IsIn(Object.values(PostStatusEnum))
    @ApiProperty({
        description: 'Post status',
        required: false,
        enum: PostStatusEnum,
        example: PostStatusEnum.PUBLISHED
    })
    status?: string;

    @IsNumber()
    @Type(() => Number)
    @ApiProperty({ description: 'Latitude coordinate', required: true })
    @Latitude()
    @IsOptional()
    lat: number;

    @IsNumber()
    @Type(() => Number)
    @ApiProperty({ description: 'Longitude coordinate', required: true })
    @Longitude()
    @IsOptional()
    lng: number;
}

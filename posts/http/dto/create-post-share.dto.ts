import { IsEnum, IsNotEmpty } from 'class-validator';
import { ApiProperty } from '@nestjs/swagger';
import { PostShareEnum } from '~posts/enums/post-share.enum';

export class CreatePostShareDto {
    @IsEnum(PostShareEnum)
    @IsNotEmpty()
    @ApiProperty({
        description: 'Share channel',
        required: true,
        enum: PostShareEnum,
        example: PostShareEnum.FACEBOOK
    })
    channel: PostShareEnum;
}

import { ApiProperty, ApiPropertyOptional } from '@nestjs/swagger';
import { IsString, IsNotEmpty, IsOptional, MaxLength, MinLength } from 'class-validator';
import { AttachmentTypeEnum } from '~core/constants/post.constant';
import { Expose, Transform } from 'class-transformer';
import { makeThumbnailBlobName } from '~storage/helpers/file-name.helper';
import { ContainsUserId } from '~core/validators/blob-name.validator';
import { MAX_BLOB_NAME_LENGTH, MIN_BLOB_NAME_LENGTH } from '~core/constants/blob-name.constant';

export class AttachmentDto {
    @IsString()
    @IsNotEmpty()
    @ContainsUserId({ message: 'file_upload_not_allowed' })
    @MaxLength(MAX_BLOB_NAME_LENGTH)
    @MinLength(MIN_BLOB_NAME_LENGTH)
    @ApiProperty({ description: 'Blob Name (must include user ID)', required: true })
    blobName: string;

    @IsString()
    @IsNotEmpty()
    @ApiProperty({ description: 'Type', required: true, enum: AttachmentTypeEnum })
    type: AttachmentTypeEnum;

    @IsString()
    @IsOptional()
    @Expose()
    @ApiPropertyOptional({ description: 'Thumbnail Blob Name (auto generated for video)' })
    @Transform(
        ({ obj }) => {
            if (String(obj?.type).toUpperCase() === AttachmentTypeEnum.VIDEO && obj?.blobName) {
                return makeThumbnailBlobName(obj.blobName);
            }
        },
        { toClassOnly: true }
    )
    thumbnailName?: string;
}

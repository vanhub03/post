import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { AttachmentTypeEnum } from '~core/constants/post.constant';

@Schema({ _id: false })
export class Attachment {
    @Prop({ type: String, required: true })
    blobName: string;

    @Prop({ type: String })
    thumbnailName?: string;

    @Prop({ type: String })
    smallThumbnailName?: string;

    @Prop({ type: String })
    mediumThumbnailName?: string;

    @Prop({ type: String })
    resizedName?: string;

    @Prop({ type: String, enum: Object.values(AttachmentTypeEnum), required: true })
    type?: AttachmentTypeEnum;

    publicUrl?: string;

    publicThumbnailUrl?: string;

    publicSmallThumbnailUrl?: string;

    publicMediumThumbnailUrl?: string;

    publicResizedUrl?: string;
}
export const AttachmentSchema = SchemaFactory.createForClass(Attachment);

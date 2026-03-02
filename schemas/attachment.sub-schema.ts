import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { AttachmentTypeEnum } from '~core/constants/post.constant';

@Schema({ _id: false })
export class Attachment {
    @Prop({ type: String, required: true })
    blobName: string;

    @Prop({ type: String })
    thumbnailName?: string;

    @Prop({ type: String, enum: Object.values(AttachmentTypeEnum), required: true })
    type?: AttachmentTypeEnum;

    publicUrl?: string;

    publicThumbnailUrl?: string;
}
export const AttachmentSchema = SchemaFactory.createForClass(Attachment);

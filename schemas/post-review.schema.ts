import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Transform, Type } from 'class-transformer';
import { ObjectId, Types } from 'mongoose';
import mongoosePaginate from 'mongoose-paginate-v2';
import { Attachment, AttachmentSchema } from '~posts/schemas/attachment.sub-schema';
import mongoose from 'mongoose';
import { Posts } from '~posts/schemas/post.schema';
import { User } from '~users/schemas/user.schema';
import { UserProfile } from '~users/schemas/user-profile.schema';

export type PostReviewDocument = PostReview & Document;

@Schema({ timestamps: true })
export class PostReview {
    @Transform(({ value }) => value.toString())
    _id: ObjectId | string;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: 'Posts' })
    @Type(() => Posts)
    post!: Types.ObjectId;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: () => 'User' })
    @Type(() => User)
    user: User | ObjectId;

    @Prop({ type: Number, min: 1, max: 5, required: true })
    rating!: number;

    @Prop({ type: String })
    content?: string;

    @Prop({
        type: [AttachmentSchema],
        default: []
    })
    attachments?: Attachment[];

    userProfile?: UserProfile;
}

export const PostReviewSchema = SchemaFactory.createForClass(PostReview);
PostReviewSchema.virtual('userProfile', {
    ref: 'UserProfile',
    localField: 'user',
    foreignField: 'user',
    justOne: true
});
PostReviewSchema.index({ post: 1, _id: -1 });
PostReviewSchema.plugin(mongoosePaginate);

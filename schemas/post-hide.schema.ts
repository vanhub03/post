import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Transform, Type } from 'class-transformer';
import mongoose, { Types } from 'mongoose';
import { Posts } from '~posts/schemas/post.schema';
import { User } from '~users/schemas/user.schema';

export type PostHideDocument = PostHide & Document;

@Schema({ timestamps: true })
export class PostHide {
    @Transform(({ value }) => value.toString())
    _id: string | Types.ObjectId;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: Posts.name, required: true })
    @Type(() => Posts)
    post!: Types.ObjectId | Posts;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: User.name, required: true })
    @Type(() => User)
    user!: Types.ObjectId | User;
}

export const PostHideSchema = SchemaFactory.createForClass(PostHide);

PostHideSchema.index({ post: 1, user: 1 }, { unique: true });

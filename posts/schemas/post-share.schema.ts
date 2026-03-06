import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import mongoose, { ObjectId, Types } from 'mongoose';
import { PostShareEnum } from '~posts/enums/post-share.enum';
import { Transform, Type } from 'class-transformer';
import { User } from '~users/schemas/user.schema';
import { Posts } from '~posts/schemas/post.schema';

export type PostShareDocument = PostShare & Document;

@Schema({ timestamps: true })
export class PostShare {
    @Transform(({ value }) => value.toString())
    _id: string | ObjectId;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: 'Posts' })
    @Type(() => Posts)
    post!: Types.ObjectId;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: () => 'User' })
    @Type(() => User)
    user!: Types.ObjectId;

    @Prop({ type: String, enum: PostShareEnum, required: true })
    channel!: PostShareEnum;
}

export const PostShareSchema = SchemaFactory.createForClass(PostShare);

PostShareSchema.index({ post: 1, _id: -1 });

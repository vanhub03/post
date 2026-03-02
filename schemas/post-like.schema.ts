import { ObjectId, Types } from 'mongoose';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Transform } from 'class-transformer';

export type PostLikeDocument = PostLike & Document;

@Schema({ timestamps: true })
export class PostLike {
    @Transform(({ value }) => value.toString())
    _id: string | ObjectId;

    @Prop({ type: Types.ObjectId, ref: () => 'Posts', required: true })
    post!: Types.ObjectId;

    @Prop({ type: Types.ObjectId, ref: () => 'User', required: true })
    user!: Types.ObjectId;
}

export const PostLikeSchema = SchemaFactory.createForClass(PostLike);

PostLikeSchema.index(
    { post: 1, user: 1 },
    {
        unique: true
    }
);

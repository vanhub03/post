import { ObjectId, Types } from 'mongoose';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Transform } from 'class-transformer';

export type PostViewDocument = PostView & Document;

@Schema({ timestamps: true })
export class PostView {
    @Transform(({ value }) => value.toString())
    _id: string | ObjectId;

    @Prop({ type: Types.ObjectId, ref: () => 'Posts', required: true })
    post!: Types.ObjectId;

    @Prop({ type: Types.ObjectId, ref: () => 'User', required: true })
    user!: Types.ObjectId;

    @Prop({ type: Number, default: 0, max: 3 })
    viewCount: number;
}

export const PostViewSchema = SchemaFactory.createForClass(PostView);

PostViewSchema.index(
    { post: 1, user: 1 },
    {
        unique: true
    }
);

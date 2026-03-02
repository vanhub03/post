import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Transform, Type } from 'class-transformer';
import mongoose, { Types } from 'mongoose';
import mongoosePaginate from 'mongoose-paginate-v2';
import { Posts } from '~posts/schemas/post.schema';
import { User } from '~users/schemas/user.schema';

export type PostSaveDocument = PostSave & Document;

@Schema({ timestamps: true })
export class PostSave {
    @Transform(({ value }) => value.toString())
    _id: string | Types.ObjectId;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: 'Posts' })
    @Type(() => Posts)
    post!: Types.ObjectId | Posts;

    @Prop({ type: mongoose.Schema.Types.ObjectId, ref: () => 'User' })
    @Type(() => User)
    user!: Types.ObjectId;
}

export const PostSaveSchema = SchemaFactory.createForClass(PostSave);

PostSaveSchema.index({ post: 1, user: 1 }, { unique: true });
PostSaveSchema.plugin(mongoosePaginate);

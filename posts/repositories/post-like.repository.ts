import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostLike, PostLikeDocument } from '~posts/schemas/post-like.schema';

@Injectable()
export class PostLikeRepository extends BaseRepository<PostLikeDocument> {
    constructor(
        @InjectModel(PostLike.name)
        private readonly postLikeModel: Model<PostLikeDocument>
    ) {
        super(postLikeModel);
    }
}

import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostDocument, Posts } from '~posts/schemas/post.schema';

@Injectable()
export class PostRepository extends BaseRepository<PostDocument> {
    constructor(@InjectModel(Posts.name) private readonly postModel: Model<PostDocument>) {
        super(postModel);
    }
}

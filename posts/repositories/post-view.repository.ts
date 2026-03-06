import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostView, PostViewDocument } from '~posts/schemas/post-view.schema';

@Injectable()
export class PostViewRepository extends BaseRepository<PostViewDocument> {
    constructor(
        @InjectModel(PostView.name)
        private readonly postViewModel: Model<PostViewDocument>
    ) {
        super(postViewModel);
    }
}

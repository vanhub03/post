import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostReview, PostReviewDocument } from '~posts/schemas/post-review.schema';

@Injectable()
export class PostReviewRepository extends BaseRepository<PostReviewDocument> {
    constructor(
        @InjectModel(PostReview.name)
        private readonly postReviewModel: Model<PostReviewDocument>
    ) {
        super(postReviewModel);
    }
}

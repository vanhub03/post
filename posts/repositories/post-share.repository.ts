import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostShare, PostShareDocument } from '~posts/schemas/post-share.schema';

@Injectable()
export class PostShareRepository extends BaseRepository<PostShareDocument> {
    constructor(
        @InjectModel(PostShare.name)
        private readonly postShareModel: Model<PostShareDocument>
    ) {
        super(postShareModel);
    }
}

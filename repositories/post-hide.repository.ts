import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { BaseRepository } from '~core/base/base.repository';
import { PostHide, PostHideDocument } from '~posts/schemas/post-hide.schema';

@Injectable()
export class PostHideRepository extends BaseRepository<PostHideDocument> {
    constructor(
        @InjectModel(PostHide.name)
        private readonly postHideModel: Model<PostHideDocument>
    ) {
        super(postHideModel);
    }

    async getHiddenPostIdsByUser(userId: string): Promise<string[]> {
        const hiddenPosts = await this.postHideModel
            .find({ user: new Types.ObjectId(userId) })
            .select('post')
            .lean();

        return hiddenPosts.map((entry) => String(entry.post));
    }
}

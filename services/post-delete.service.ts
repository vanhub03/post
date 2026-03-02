import { Injectable } from '@nestjs/common';
import { PostRepository } from '~posts/repositories/post.repository';
import { PostSaveRepository } from '~posts/repositories/post-save.repository';
import { PostLikeRepository } from '~posts/repositories/post-like.repository';
import { HashtagService } from '~hashtags/services/hashtag.service';
import { PostShareRepository } from '~posts/repositories/post-share.repository';
import { ensureCompleted } from '~core/helpers/promise.helper';
import { PostReviewRepository } from '~posts/repositories/post-review.repository';
import { TextToSpeechRepository } from '~text-to-speech/repositories/text-to-speech.repository';

@Injectable()
export class PostDeleteService {
    constructor(
        private readonly postRepository: PostRepository,
        private readonly postSaveRepository: PostSaveRepository,
        private readonly postLikeRepository: PostLikeRepository,
        private readonly postShareRepository: PostShareRepository,
        private readonly postReviewRepository: PostReviewRepository,
        private readonly hashtagService: HashtagService,
        private readonly textToSpeechRepository: TextToSpeechRepository
    ) {}

    async deletePostsAndCascadeDeletion(userId: string): Promise<void> {
        const posts = await this.postRepository.find({ where: { author: userId }, select: '_id hashTags' });
        if (!posts.length) {
            return;
        }

        const postIds = posts.map((post) => post._id.toString());
        const hashtags = posts.flatMap((post) => post.hashTags || []);

        await ensureCompleted([
            this.postRepository.deleteMany({ where: { author: userId } }),
            this.postLikeRepository.deleteMany({ where: { post: { $in: postIds } } }),
            this.postSaveRepository.deleteMany({ where: { post: { $in: postIds } } }),
            this.postShareRepository.deleteMany({ where: { post: { $in: postIds } } }),
            this.postReviewRepository.deleteMany({ where: { post: { $in: postIds } } }),
            this.textToSpeechRepository.deleteMany({ where: { postId: { $in: postIds } } })
        ]);

        if (hashtags.length) {
            await this.hashtagService.queueDecrementHashtagCounts(hashtags);
        }
    }
}

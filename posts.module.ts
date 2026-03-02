import { forwardRef, Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { ElasticsearchModule } from '@nestjs/elasticsearch';
import { BullModule } from '@nestjs/bullmq';
import PostsController from './http/controllers/post.controller';
import { PostInteractionsController } from './http/controllers/post-interactions.controller';
import { PostCronController } from './http/controllers/post-cron.controller';
import { Posts, PostSchema } from './schemas/post.schema';
import { PostShare, PostShareSchema } from './schemas/post-share.schema';
import { PostReview, PostReviewSchema } from './schemas/post-review.schema';
import { PostLike, PostLikeSchema } from './schemas/post-like.schema';
import { PostSave, PostSaveSchema } from './schemas/post-save.schema';
import { PostView, PostViewSchema } from './schemas/post-view.schema';
import { PostHide, PostHideSchema } from './schemas/post-hide.schema';
import { PostsService } from './services/posts.service';
import { PostInteractionsService } from './services/post-interactions.service';
import { PostReviewsService } from './services/post-reviews.service';
import { PostCleanupService } from './services/post-cleanup.service';
import { PostRepository } from './repositories/post.repository';
import { PostShareRepository } from './repositories/post-share.repository';
import { PostReviewRepository } from './repositories/post-review.repository';
import { PostLikeRepository } from './repositories/post-like.repository';
import { PostSaveRepository } from './repositories/post-save.repository';
import { PostViewRepository } from './repositories/post-view.repository';
import { PostHideRepository } from './repositories/post-hide.repository';
import { CategoryModule } from '~categories/category.module';
import { elasticsearchConfig } from '~config/elasticsearch.config';
import { FollowsModule } from '~follows/follows.module';
import { HashtagsModule } from '~hashtags/hashtags.module';
import { BadgeAuthModule } from '~badge-auth/badge-auth.module';
import { BadgePostService } from './services/badge-post.service';
import { UserModule } from '~users/user.module';
import { PostDeleteService } from './services/post-delete.service';
import { PostModerationService } from './services/post-moderation.service';
import { ContentModerationModule } from '~content-moderation/content-moderation.module';
import { BlocksModule } from '~user-blocks/blocks.module';
import { ReportsModule } from '~reports/reports.module';
import { NotificationModule } from '~notifications/notification.module';
import { TextToSpeechModule } from '~text-to-speech/text-to-speech.module';
import { POST_CLEANUP_QUEUE } from './constants/queue-name.constants';
import { PostCleanupProcessor } from './processors/post-cleanup.processor';
import { CoreModule } from '~core/core.module';

@Module({
    imports: [
        MongooseModule.forFeature([
            { name: Posts.name, schema: PostSchema },
            { name: PostShare.name, schema: PostShareSchema },
            { name: PostReview.name, schema: PostReviewSchema },
            { name: PostLike.name, schema: PostLikeSchema },
            { name: PostSave.name, schema: PostSaveSchema },
            { name: PostView.name, schema: PostViewSchema },
            { name: PostHide.name, schema: PostHideSchema }
        ]),
        BullModule.registerQueue({ name: POST_CLEANUP_QUEUE }),
        CategoryModule,
        HashtagsModule,
        ElasticsearchModule.registerAsync({
            useFactory: elasticsearchConfig
        }),
        FollowsModule,
        BlocksModule,
        HashtagsModule,
        BadgeAuthModule,
        UserModule,
        NotificationModule,
        ContentModerationModule,
        CoreModule,
        forwardRef(() => ReportsModule),
        TextToSpeechModule
    ],
    controllers: [PostsController, PostInteractionsController, PostCronController],
    providers: [
        PostsService,
        PostInteractionsService,
        PostReviewsService,
        BadgePostService,
        PostDeleteService,
        PostModerationService,
        PostCleanupService,
        PostCleanupProcessor,
        PostRepository,
        PostShareRepository,
        PostReviewRepository,
        PostLikeRepository,
        PostSaveRepository,
        PostViewRepository,
        PostHideRepository
    ],
    exports: [
        PostsService,
        PostInteractionsService,
        PostReviewsService,
        PostDeleteService,
        PostCleanupService,
        PostRepository,
        PostShareRepository,
        PostReviewRepository,
        PostLikeRepository,
        PostSaveRepository,
        PostViewRepository,
        PostHideRepository
    ]
})
export class PostsModule {}

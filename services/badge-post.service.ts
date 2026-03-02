import { BadRequestException, Injectable } from '@nestjs/common';
import { BadgeAuthDelegateService } from '~badge-auth/services/badge-auth-delegate.service';
import { BadgeAuthProgress } from '~badge-auth/types/badge-auth-progress.type';
import { PostStatusEnum } from '~posts/enums/post-status.enum';
import { PostRepository } from '~posts/repositories/post.repository';
import { PostDocument } from '~posts/schemas/post.schema';
import { BadgeHelper } from '~subscriptions/helpers/badge.helper';
import { User } from '~users/schemas/user.schema';
import { BadgeSessionScreenEnum } from '~auth/enums/badge-auth-step.enum';
import { BadgeAuthSelectPhoneDto } from '~badge-auth/http/dto/badge-auth-select-phone.dto';
import { BadgeAuthSessionService } from '~badge-auth/services/badge-auth-session.service';
import { BadgeAuthVerifyOtpDto } from '~badge-auth/http/dto/badge-auth-verify-otp.dto';
import { PostModerationStateEnum } from '~content-moderation/enums/post-moderation-state.enum';
import { PostModerationService } from './post-moderation.service';

@Injectable()
export class BadgePostService {
    constructor(
        private readonly badgeAuthDelegateService: BadgeAuthDelegateService,
        private readonly badgeAuthSessionService: BadgeAuthSessionService,
        private readonly postRepository: PostRepository,
        private readonly postModerationService: PostModerationService
    ) {}

    async advanceNextStatus(post: PostDocument, author: User): Promise<PostDocument | BadgeAuthProgress> {
        if (BadgeHelper.shouldVerifyBadgePhoneNumbers(author)) {
            await this.postRepository.updateOne({
                where: { _id: post._id },
                data: { status: PostStatusEnum.PHONE_VERIFICATION }
            });

            return this.badgeAuthDelegateService.initializeSession(
                author._id.toString(),
                BadgeSessionScreenEnum.CREATE_POST,
                post._id.toString()
            );
        }

        // Set moderationState to PENDING and queue all moderation types
        await this.postRepository.updateOne({
            where: { _id: post._id },
            data: { moderationState: PostModerationStateEnum.PENDING }
        });

        await this.postModerationService.queuePostModeration(String(post._id));

        return post;
    }

    private async validateSession(sessionId: string, userId: string): Promise<PostDocument> {
        const session = await this.badgeAuthSessionService.findOneOrFail({ where: { sessionId, user: userId } });
        if (!session.post) {
            throw new BadRequestException({
                translate: 'error.badge.session_not_found'
            });
        }

        return this.postRepository.findOneOrFail({ where: { _id: session.post } });
    }

    async sendOtpStep(sessionId: string, dto: BadgeAuthSelectPhoneDto, userId: string): Promise<BadgeAuthProgress> {
        await this.validateSession(sessionId, userId);

        return this.badgeAuthDelegateService.sendOtpStep(sessionId, dto);
    }

    async verifyOtpStep(sessionId: string, dto: BadgeAuthVerifyOtpDto, userId: string): Promise<BadgeAuthProgress> {
        const post = await this.validateSession(sessionId, userId);

        const progress = await this.badgeAuthDelegateService.verifyOtpStep(sessionId, dto);
        if (progress.isCompleted) {
            await this.postRepository.updateOne({
                where: { _id: post._id },
                data: {
                    status: PostStatusEnum.PENDING,
                    moderationState: PostModerationStateEnum.PENDING
                }
            });

            // Queue post for content moderation after phone verification is complete
            await this.postModerationService.queuePostModeration(String(post._id));
        }

        return progress;
    }
}

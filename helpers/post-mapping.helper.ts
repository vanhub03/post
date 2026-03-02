import { set as _set } from 'lodash';
import { Posts } from '../schemas/post.schema';
import { User } from '~users/schemas/user.schema';
import { StorageService } from '~storage/services/storage.service';
import { mapPostAttachmentsToPublicUrls } from '~core/helpers/attachment.helper';
import { addAvatarAndBannerUrls } from '~core/helpers/user-profile.helper';
import { ModerationHelper } from '~content-moderation/helpers/moderation.helper';

/**
 * Maps post data to response format including likes, saves and attachments
 * @param posts Posts to map
 * @param user Current user
 * @param storageService Storage service for attachment URLs
 * @param isLikedFn Function to check if user has liked post
 * @param isSavedFn Function to check if user has saved post
 * @param mapDistance Optional map of distances
 * @returns Mapped posts with public URLs and user interaction data
 */
export async function mapPostsToResponse(
    posts: Posts[],
    user: User,
    storageService: StorageService,
    isLikedFn: (postId: string, user: User) => Promise<boolean>,
    isSavedFn: (postId: string, user: User) => Promise<boolean>,
    isFollowingFn: (post: Posts, user: User) => Promise<boolean>,
    mapDistance?: Map<string, number>
): Promise<Posts[]> {
    return Promise.all(
        posts.map(async (post) => {
            const postId = post._id as string;
            const [isLiked, isSaved, mappedPost, isFollowing] = await Promise.all([
                isLikedFn(postId, user),
                isSavedFn(postId, user),
                mapPostAttachmentsToPublicUrls(post, storageService),
                isFollowingFn(post, user)
            ]);

            _set(post, 'author.isFollowing', isFollowing);
            post.author.userProfile = await addAvatarAndBannerUrls(post.author?.userProfile, storageService);
            const showPhoneNumber = isShowPhoneNumber(post);
            if (!showPhoneNumber) {
                delete post.author.phoneNumber;
            }

            return {
                distance: mapDistance?.get(String(postId)),
                ...mappedPost,
                userProfile: post.author?.userProfile,
                isLiked,
                isSaved,
                rejectReasons: ModerationHelper.translateReasons(post.rejectReasons)
            };
        })
    );
}

export function isShowPhoneNumber(post: Posts): boolean {
    return post.allowPostPhoneNumber;
}

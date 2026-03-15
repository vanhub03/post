import 'package:flutter/material.dart';
import 'package:like_button/like_button.dart';
import 'package:neme/app/core.dart';

class PostBottomActionWidget extends StatelessWidget {
  final PostModel post;
  final Future<bool> Function()? onLikeTap;
  final Future<bool> Function()? onSaved;
  final VoidCallback? onChatTap;
  final VoidCallback? onMenuTap;
  final VoidCallback? onReviewTap;

  const PostBottomActionWidget({
    super.key,
    required this.post,
    this.onLikeTap,
    this.onSaved,
    this.onChatTap,
    this.onMenuTap,
    this.onReviewTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _buildLikeButton(context),
        const SizedBox(width: AppProperties.itemSpace),
        GestureDetector(
          onTap: onReviewTap,
          child: ActionItemWidget(
            icon: PhosphorIconsRegular.star,
            label: S.of(context).reviewsCount(
                  post.reviewAvgRating?.toStringAsFixed(1) ?? '0',
                  post.reviewCount ?? 0,
                ),
          ),
        ),
        if (onSaved != null) ...[
          const SizedBox(width: AppProperties.itemSpace),
          IconButton(
            onPressed: onSaved,
            icon: Icon(
              post.isSaved == true
                  ? PhosphorIconsFill.bookmarkSimple
                  : PhosphorIconsRegular.bookmarkSimple,
              color: post.isSaved == true
                  ? context.appColors.primary
                  : context.appColors.grey.shade400,
            ),
          ),
        ],
        if (onChatTap != null) ...[
          const SizedBox(width: AppProperties.lineSpace),
          IconButton(
            onPressed: onChatTap,
            icon: Icon(
              PhosphorIconsRegular.chatsCircle,
              color: context.appColors.grey.shade400,
            ),
          ),
        ],
        const Spacer(),
        if (onMenuTap != null)
          IconButton(
            onPressed: onMenuTap,
            icon: Icon(
              PhosphorIconsBold.dotsThreeVertical,
              color: context.appColors.grey.shade400,
            ),
          )
      ],
    );
  }

  Widget _buildLikeButton(BuildContext context) {
    return LikeButton(
      size: 24,
      onTap: (isLiked) async {
        if (onLikeTap != null) {
          return await onLikeTap?.call();
        }
        return false;
      },
      circleColor: CircleColor(
        start: context.appColors.grey,
        end: context.appColors.primary,
      ),
      bubblesColor: BubblesColor(
        dotPrimaryColor: context.appColors.grey,
        dotSecondaryColor: context.appColors.primary,
      ),
      likeBuilder: (bool isLiked) {
        if (isLiked) {
          return Icon(
            PhosphorIconsFill.thumbsUp,
            color: context.appColors.primary,
            size: 24,
          );
        }
        return Icon(
          PhosphorIconsRegular.thumbsUp,
          color: context.appColors.grey.shade400,
          size: 24,
        );
      },
      likeCount: post.likeCount ?? 0,
      isLiked: post.isLiked ?? false,
      countBuilder: (int? count, bool isLiked, String text) {
        return Text(
          (count ?? 0).toString().toNumericFormat,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: context.appColors.grey.shade400,
                fontWeight: FontWeight.w400,
              ),
        );
      },
    );
  }
}

class ActionItemWidget extends StatelessWidget {
  final PhosphorFlatIconData icon;
  final String label;
  final VoidCallback? onTap;

  const ActionItemWidget({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          onTap: onTap,
          child: PhosphorIcon(
            icon,
            color: context.appColors.grey.shade400,
          ),
        ),
        const SizedBox(width: AppProperties.smallSpace),
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: context.appColors.grey.shade400,
                fontWeight: FontWeight.w400,
              ),
        ),
      ],
    );
  }
}

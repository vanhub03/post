import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostItemWidget extends StatelessWidget {
  final PostModel post;
  final bool initialExpandedContent;
  final bool isEnablePostStatus;
  final bool isEnableAccountType;
  final bool isEnableCardColorType;
  final Axis direction;
  final int contentWrapLines;
  final bool isVisiblePostAction;
  final Future<bool> Function()? followOnClick;
  final Future<bool> Function()? likeOnClick;
  final Future<bool> Function()? onSaved;
  final VoidCallback? shareOnClick;
  final VoidCallback? menuOnClick;
  final VoidCallback? onReviewTap;
  final VoidCallback? postDetailsOnClick;

  const PostItemWidget({
    Key? key,
    required this.post,
    this.initialExpandedContent = false,
    this.isEnableAccountType = true,
    this.isEnablePostStatus = false,
    this.isEnableCardColorType = false,
    this.followOnClick,
    this.likeOnClick,
    this.onSaved,
    this.shareOnClick,
    this.menuOnClick,
    this.onReviewTap,
    this.postDetailsOnClick,
    this.direction = Axis.vertical,
    this.contentWrapLines = 2,
    this.isVisiblePostAction = true,
  }) : super(key: key);

  void _locationOnClick(BuildContext context) {
    Get.toNamed(
      Routes.postDirection,
      arguments: DirectionInput(
        post: post,
        autoDirection: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    AccountType accountType = post.author?.accountType ?? AccountType.normal;
    Color typeColor = accountType.getBackgroundColor(context);
    return Card(
      color: isEnableCardColorType ? typeColor : null,
      surfaceTintColor: isEnableCardColorType ? Colors.transparent : null,
      child: InkWell(
        onTap: postDetailsOnClick,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PostImageWidget(
              postMedias: post.postMedias(),
              accountType: post.author?.accountType,
              postStatus: post.status,
              numOfImages: post.numOfImages(),
              numOfVideos: post.numOfVideos(),
              location: post.location,
              distance: post.distance,
              isEnableAccountType: isEnableAccountType,
              isEnablePostStatus: isEnablePostStatus,
              enableLocationRealtime: post.enableLocationRealtime.orFalse(),
              onTap: postDetailsOnClick,
              title: post.title ?? '',
              height: AppProperties.postItemImageHeight,
              onLocationTap: () {
                _locationOnClick(context);
              },
            ),
            const Space(value: AppProperties.smallSpace),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppProperties.lineSpace,
              ),
              child: AuthorInfoWidget(
                author: post.author,
                postTime: post.createdAt,
                totalViews: post.viewCount,
                followOnClick: followOnClick,
                isFollowing: post.author?.isFollowing ?? false,
              ),
            ),
            _buildPostContent(context: context),
            if (isVisiblePostAction) ...[
              Padding(
                padding: const EdgeInsets.only(
                  left: AppProperties.itemSpace,
                  right: AppProperties.lineSpace,
                ),
                child: PostBottomActionWidget(
                  post: post,
                  onLikeTap: likeOnClick,
                  onMenuTap: menuOnClick,
                  onReviewTap: onReviewTap,
                  onSaved: onSaved,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildPostContent({
    required BuildContext context,
  }) {
    Widget contentWidget = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppProperties.itemSpace,
      ),
      child: ClickableTextWidget(
        text: post.content.nullToEmpty.toQuillPlainText(),
        maxLines: contentWrapLines,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
    if (direction == Axis.horizontal) {
      return Expanded(
          child: SingleChildScrollView(
        child: contentWidget,
      ));
    }
    return contentWidget;
  }
}

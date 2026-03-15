import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostListHorizontalView extends StatelessWidget {
  const PostListHorizontalView(
      {super.key,
      required this.controller,
      this.scrollController,
      this.emptyMessage,
      this.isVisiblePostAction = true});

  final PostListController controller;
  final ScrollController? scrollController;
  final String? emptyMessage;
  final bool isVisiblePostAction;

  Future<bool> _likeOnClick(PostModel post, BuildContext context) async {
    return await controller.updateLikeStatus(
      context: context,
      post: post,
    );
  }

  Future<bool> _followOnClick(PostModel post, BuildContext context) async {
    return await controller.updateFollowStatus(
      context: context,
      post: post,
    );
  }

  Future<bool> _bookmarkOnClick(PostModel post, BuildContext context) async {
    return await controller.updateBookmarkStatus(
      context: context,
      post: post,
    );
  }

  Future<void> _postItemClick(PostModel post) async {
    final result = await Get.toNamed(
      Routes.postDetail,
      arguments: PostDetailsArgument(
        post: post,
      ),
      parameters: {
        'id': post.postId,
      },
    );
    if (result != null && result is PostDetailsResult) {
      if (result.isDeleted) {
        controller.removeItem(post);
        ToastMessage.complete(
          context: Get.context!,
          message: S.of(Get.context!).postDeletedSuccessfully,
        ).show();
      } else if (result.isBlocked) {
        controller.onBlockedUser(post);
      } else if (result.post != null) {
        controller.updateItem(result.post!);
      }
    }
  }

  Future<void> _menuOnClick(PostModel post, BuildContext context) async {
    Get.put(PostOptionController(), tag: post.postId);
    await showAppBottomSheet(
      title: S.of(context).features,
      body: PostOptionsWidget(
        isMyPost: controller.isMyPost(post),
        post: post,
        onUpdate: (PostModel postUpdated) {
          controller.updateItem(postUpdated);
        },
        onDelete: () {
          controller.removeItem(post);
          ToastMessage.complete(
            context: context,
            message: S.of(context).postDeletedSuccessfully,
          ).show();
        },
        onHidePost: () {
          controller.removeItem(post);
        },
      ),
    );
    Get.delete<PostOptionController>(tag: post.postId);
  }

  @override
  Widget build(BuildContext context) {
    return LimitedScaleFactor(
      child: Scaffold(
        body: _buildBodyContent(context),
      ),
    );
  }

  Widget _buildBodyContent(BuildContext context) {
    return CustomEasyPagingHorizontal<PostModel>(
      controller: controller.pagingController,
      emptyWidgetBuilder: (context) => Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: Get.width - AppProperties.contentMargin * 2,
          decoration: BoxDecoration(
            border: Border.all(
              color: context.appColors.primaryBorder,
            ),
            borderRadius: BorderRadius.circular(AppProperties.circleRadius),
          ),
          child: EmptyDataWidget(
            text: emptyMessage,
          ),
        ),
      ),
      startLoadingWidget: Center(
        child: _buildStartLoading(context),
      ),
      carouselWidget: const SizedBox(width: AppProperties.contentMargin),
      itemBuilder: <PostModel>(context, index, item) {
        bool isMyPost = controller.isMyPost(item);
        return Container(
          padding: const EdgeInsets.only(
            right: AppProperties.lineSpace,
          ),
          width: Get.width - AppProperties.contentMargin * 2,
          child: PostItemWidget(
            post: item,
            postDetailsOnClick: () => _postItemClick(item),
            onReviewTap: () => _postItemClick(item),
            likeOnClick: () async => _likeOnClick(item, context),
            onSaved: () async => _bookmarkOnClick(item, context),
            followOnClick:
                isMyPost ? null : () async => _followOnClick(item, context),
            menuOnClick: () async => _menuOnClick(item, context),
            isEnableCardColorType: true,
            direction: Axis.horizontal,
            contentWrapLines: 1,
            isVisiblePostAction: isVisiblePostAction,
          ),
        );
      },
    );
  }

  Widget _buildStartLoading(BuildContext context) {
    double maxWidth = context.width - AppProperties.contentMargin * 2;
    double minWidth = maxWidth / 4;
    return ShimmerLoading(
      isEnableScroll: false,
      shimmerChildBuilder: (context, idx) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              width: maxWidth,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(
                    AppProperties.circleRadius,
                  ),
                ),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
            const Space(),
            Container(
              width: MathUtils.getRandomNumber(
                min: minWidth.floor(),
                max: maxWidth.floor(),
              ).toDouble(),
              height: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }
}

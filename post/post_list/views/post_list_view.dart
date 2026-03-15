import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostListView extends StatelessWidget {
  const PostListView({
    super.key,
    required this.controller,
    this.scrollController,
    this.carouselWidget,
  });

  final PostListController controller;
  final ScrollController? scrollController;
  final Widget? carouselWidget;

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
    return CustomEasyPaging<PostModel>(
      controller: controller.pagingController,
      carouselWidget: carouselWidget,
      emptyWidgetBuilder: (context) => const EmptyDataWidget(),
      startLoadingWidget: const StartLoadingWidget(),
      itemBuilder: <PostModel>(context, index, item) {
        bool isMyPost = controller.isMyPost(item);
        return Padding(
          padding: const EdgeInsets.only(
            bottom: AppProperties.lineSpace,
          ),
          child: PostItemWidget(
            post: item,
            postDetailsOnClick: () => _postItemClick(item),
            onReviewTap: () => _postItemClick(item),
            likeOnClick: () async => _likeOnClick(item, context),
            onSaved: () async => _bookmarkOnClick(item, context),
            followOnClick:
                isMyPost ? null : () async => _followOnClick(item, context),
            menuOnClick: () async => _menuOnClick(item, context),
          ),
        );
      },
    );
  }
}

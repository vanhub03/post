import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class MyPostListView extends StatelessWidget {
  const MyPostListView({
    super.key,
    required this.controller,
    this.scrollController,
  });

  final PostListController controller;
  final ScrollController? scrollController;

  Future<bool> _likeOnClick(PostModel post, BuildContext context) async {
    return await controller.updateLikeStatus(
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
    // draft posts, start edit post
    if (post.status == PostStatus.draft) {
      final result = await Get.toNamed(
        Routes.createPost,
        arguments: post,
      );

      if (result != null && result == true) {
        controller.removeItem(post);
      }
      return;
    }

    PostDetailsArgument detailsArg = PostDetailsArgument(post: post);
    if (!post.status.isApproved) {
      detailsArg = PostDetailsArgument(
        post: post,
      );
    }

    final result = await Get.toNamed(
      Routes.postDetail,
      arguments: detailsArg,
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
        isMyPost: true,
        post: post,
        isEnablePostOptions: post.status.isApproved,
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
      emptyWidgetBuilder: (context) => const EmptyDataWidget(),
      startLoadingWidget: const StartLoadingWidget(),
      itemBuilder: <PostModel>(context, index, item) {
        PostStatus status = item.status;
        return Padding(
          padding: const EdgeInsets.only(
            bottom: AppProperties.lineSpace,
          ),
          child: PostItemWidget(
            post: item,
            isEnableAccountType: false,
            isEnablePostStatus: true,
            postDetailsOnClick: () => _postItemClick(item),
            onReviewTap: () => _postItemClick(item),
            likeOnClick: status.isApproved
                ? () async => _likeOnClick(item, context)
                : null,
            onSaved: status.isApproved
                ? () async => _bookmarkOnClick(item, context)
                : null,
            menuOnClick: () async => _menuOnClick(item, context),
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostOptionsWidget extends GetView<PostOptionController> {
  final Function(PostModel) onUpdate;
  final VoidCallback onDelete;
  final VoidCallback? onHidePost;
  final bool isMyPost;
  final bool isEnablePostOptions;
  final bool isEnableBookmark;
  final PostModel post;

  const PostOptionsWidget({
    super.key,
    required this.onUpdate,
    required this.onDelete,
    this.onHidePost,
    required this.isMyPost,
    required this.post,
    this.isEnablePostOptions = true,
    this.isEnableBookmark = false,
  });

  @override
  String get tag => post.postId;

  Future<void> _handleDeletePost(BuildContext context) async {
    bool isSuccess = await controller.deletePost(context, post.postId);
    if (isSuccess) {
      Future.delayed(const Duration(milliseconds: 200), () {
        Navigator.of(context).pop();
        onDelete.call();
      });
    }
  }

  Future<void> _handleHidePost(BuildContext context) async {
    bool isSuccess = await controller.hidePost(context, post.postId);
    if (isSuccess) {
      Future.delayed(const Duration(milliseconds: 200), () {
        Navigator.of(context).pop();
        if (onHidePost != null) {
          onHidePost!.call();
        }
        ToastMessage.complete(
          context: context,
          message: S.of(context).postHiddenSuccessfully,
        ).show();
      });
    }
  }

  Future<void> _deleteOnClick(BuildContext context) async {
    await Get.dialog(
      CommonConfirmationDialog(
        title: S.of(context).deletePost,
        content: S.of(context).deletePostConfirmation,
        type: DialogType.warning,
        isShowCancelButton: true,
        confirmTitle: S.of(context).delete,
        cancelTitle: S.of(context).cancel,
        onYes: () {
          _handleDeletePost(context);
        },
        onNo: () => Navigator.of(context).pop(),
      ),
    );
  }

  Future<void> _editOnClick(BuildContext context) async {
    final result = await Get.toNamed(
      Routes.createPost,
      arguments: post,
    );
    if (result != null && result == true) {
      // If post is updated, then call onUpdate to refresh the post item
      PostModel? postUpdated = await controller.fetchPostData(post.postId);
      onUpdate.call(postUpdated ?? post);
    }
    Navigator.of(context).pop();
  }

  void _directionsOnClick(BuildContext context) {
    Navigator.of(context).pop();
    Get.toNamed(
      Routes.postDirection,
      arguments: DirectionInput(
        post: post,
        autoDirection: false,
      ),
    );
  }

  void _callOnClick(BuildContext context) {
    Navigator.of(context).pop();
    bool allowPostPhoneNumber = post.author?.allowPostPhoneNumber ?? false;
    String phoneNumberForCall = post.author?.phoneNumberForCall ?? '';
    if (!allowPostPhoneNumber) {
      Get.dialog(
        CommonConfirmationDialog(
          title: S.of(context).call,
          content: S.of(context).hiddenPhoneNumber,
          type: DialogType.error,
          confirmTitle: S.of(context).ok,
        ),
      );
    } else if (phoneNumberForCall.isEmpty) {
      Get.dialog(
        CommonConfirmationDialog(
          title: S.of(context).call,
          content: S.of(context).phoneNumberIncorrect,
          type: DialogType.error,
          confirmTitle: S.of(context).ok,
        ),
      );
    } else {
      Get.dialog(
        CommonConfirmationDialog(
          iconAssetCustom: AppAsset.callIc,
          title: S.of(context).doYouWantToCall(phoneNumberForCall),
          type: DialogType.warning,
          isShowCancelButton: true,
          confirmTitle: S.of(context).call,
          cancelTitle: S.of(context).cancel,
          onYes: () async {
            bool isSuccess = await UrlUtils.openPhoneDialer(phoneNumberForCall);
            if (!isSuccess) {
              Future.delayed(const Duration(milliseconds: 200), () {
                ToastMessage.error(
                  context: Get.context!,
                  message: S.current.cannotMakePhoneCall,
                ).show();
              });
            }
          },
        ),
      );
    }
  }

  void _chatOnClick(BuildContext context) {
    Navigator.of(context).pop();
    Get.toNamed(
      Routes.chatBox,
      arguments: ChatInputArgument(user: post.author),
    );
  }

  void _reportOnClick(BuildContext context) {
    Navigator.of(context).pop();
    showReportView(
      context: context,
      reportTarget: post.postId,
    );
  }

  void _shareOnClick(BuildContext context) {
    Navigator.of(context).pop();
    String shareLink = AppApi.sharePostDeeplink(post.postId);
    UrlUtils.shareLink(
      context,
      S.of(context).sharePostContent(shareLink),
    );
  }

  Future<void> _bookmarkOnClick(BuildContext context) async {
    final newPost = await controller.updateBookmarkPost(context, post);
    if (newPost == null) return;
    // Delay to allow the bottom sheet to close smoothly before updating the UI
    Future.delayed(const Duration(milliseconds: 200), () {
      Navigator.of(context).pop();
      ToastMessage.complete(
        context: context,
        message: newPost.isSaved == true
            ? S.of(context).addedToBookmarks
            : S.of(context).removedFromBookmarks,
      ).show();
      onUpdate.call(newPost);
    });
  }

  Future<void> _hidePost(BuildContext context) async {
    await Get.dialog(
      CommonConfirmationDialog(
        title: S.of(context).hidePost,
        content: S.of(context).areYouSureWantToHideThisPost,
        type: DialogType.warning,
        isShowCancelButton: true,
        confirmTitle: S.of(context).yes,
        cancelTitle: S.of(context).no,
        onYes: () {
          _handleHidePost(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isSaved = post.isSaved == true;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(height: 1, color: context.grey.shade200),
        if (isMyPost) ...[
          if (!post.status.isPending)
            ListTile(
              leading: const Icon(Icons.edit),
              title: Text(S.of(context).editPost),
              onTap: () => _editOnClick(context),
            ),
          ListTile(
            leading: Icon(
              PhosphorIconsRegular.trash,
              color: context.appColors.errorAlert,
            ),
            title: Text(
              S.of(context).deletePost,
              style: TextStyle(color: context.appColors.errorAlert),
            ),
            onTap: () => _deleteOnClick(context),
          ),
        ],
        if (isEnablePostOptions) ...[
          ListTile(
            leading: const Icon(PhosphorIconsRegular.mapPin),
            title: Text(S.of(context).direction),
            onTap: () => _directionsOnClick(context),
          ),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.phone),
            title: Text(S.of(context).call),
            onTap: () => _callOnClick(context),
          ),
          ListTile(
            leading: const Icon(PhosphorIconsRegular.shareFat),
            title: Text(S.of(context).share),
            onTap: () => _shareOnClick(context),
          ),
          if (isEnableBookmark)
            ListTile(
              leading: isSaved
                  ? Icon(
                      PhosphorIconsFill.bookmarkSimple,
                      color: context.appColors.primary,
                    )
                  : const Icon(PhosphorIconsRegular.bookmarkSimple),
              title: Text(isSaved
                  ? S.of(context).removeBookmark
                  : S.of(context).bookmark),
              onTap: () => _bookmarkOnClick(context),
            ),
          if (!isMyPost) ...[
            ListTile(
              leading: const Icon(PhosphorIconsRegular.chatsCircle),
              title: Text(S.of(context).chat),
              onTap: () => _chatOnClick(context),
            ),
            ListTile(
              leading: const Icon(PhosphorIconsRegular.flagBanner),
              title: Text(S.of(context).report),
              onTap: () => _reportOnClick(context),
            ),
            ListTile(
              leading: const Icon(PhosphorIconsRegular.eyeClosed),
              title: Text(S.of(context).hidePost),
              onTap: () => _hidePost(context),
            ),
          ],
        ],
      ],
    );
  }
}

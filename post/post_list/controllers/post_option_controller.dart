import 'package:flutter/widgets.dart';
import 'package:neme/app/core.dart';

class PostOptionController extends GetxController {
  final PostHttpService _postHttpService = Get.find();
  final UserHttpService _userHttpService = Get.find();

  Future<PostModel?> fetchPostData(String postId) async {
    final response = await _postHttpService.getPostDetails(postId);
    return response.data;
  }

  Future<bool> deletePost(BuildContext context, String postId) async {
    final response = await _postHttpService.deletePost(postId);
    if (response.isSuccess()) {
      return true;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return false;
  }

  Future<PostModel?> updateBookmarkPost(
    BuildContext context,
    PostModel post,
  ) async {
    BaseResp response;
    ProcessingDialog dialog = ProcessingDialog.show();
    if (post.isSaved == true) {
      response = await _postHttpService.unBookmarkPost(post.postId);
    } else {
      response = await _postHttpService.addBookmarkPost(post.postId);
    }
    dialog.hide();
    if (response.isSuccess()) {
      post.isSaved = !(post.isSaved == true);
      return post;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return null;
  }

  Future<bool> blockUser(BuildContext context, String userId) async {
    final response = await _userHttpService.blockUser(userId);
    if (response.isSuccess()) {
      return true;
    } else {
      ToastMessage.responseError(
        context: context,
        resp: response,
      ).show();
    }
    return false;
  }

  Future<bool> hidePost(BuildContext context, String postId) async {
    final response = await _postHttpService.hidePost(postId);
    if (response.isSuccess()) {
      return true;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return false;
  }
}

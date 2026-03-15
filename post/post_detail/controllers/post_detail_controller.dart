import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:neme/app/core.dart';
import 'dart:convert';
import 'package:flutter_quill/flutter_quill.dart';

class PostDetailController extends GetxController {
  final GlobalController _gc = GlobalController.instance;
  final ReviewHttpService _reviewHttpService = Get.find();
  final PostHttpService _postHttpService = Get.find();
  final UserHttpService _userHttpService = Get.find();
  final TextToSpeechController _textToSpeechController = Get.find();
  QuillController? quillController;

  Rxn<PostModel> _post = Rxn<PostModel>();

  PostModel? get post => _post.value;

  set post(PostModel? value) {
    _post.value = value;
    if (value != null) {
      _initQuillController(value.content ?? '');
    }
  }

  SearchReviewRequest _searchReviewRequest = SearchReviewRequest(
    page: 1,
    perPage: AppDefines.maxReviewsInPostDetails + 1,
  );

  final RxList<ReviewModel> _reviews = <ReviewModel>[].obs;

  List<ReviewModel> get reviews => _reviews;

  set reviews(List<ReviewModel> value) => _reviews.value = value;

  final isReviewLoading = false.obs;

  bool get isReviewLoadingValue => isReviewLoading.value;

  set isReviewLoadingValue(bool value) => isReviewLoading.value = value;

  final _isPostLoading = false.obs;

  bool get isPostLoading => _isPostLoading.value;

  set isPostLoading(bool value) => _isPostLoading.value = value;

  bool _likeProcessing = false;
  bool _followProcessing = false;
  late PostDetailsArgument postDetailsConfig;

  TextToSpeechController get ttsController => _textToSpeechController;

  void _initQuillController(String content) {
    try {
      if (content.trim().startsWith('[{')) {
        var json = jsonDecode(content);
        quillController = QuillController(
          document: Document.fromJson(json),
          selection: const TextSelection.collapsed(offset: 0),
        );
      } else {
        final doc = Document();
        if (content.isNotEmpty) {
          doc.insert(0, content);
        }
        quillController = QuillController(
          document: doc,
          selection: const TextSelection.collapsed(offset: 0),
        );
      }
    } catch (e) {
      quillController = QuillController.basic();
    }

    quillController?.readOnly = true;
  }

  @override
  Future<void> onInit() async {
    _initData();
    super.onInit();
  }

  @override
  void onClose() {
    _textToSpeechController.stop();
    super.onClose();
  }

  void selectTtsVoice(TtsVoice voice) {
    _textToSpeechController.selectVoice(voice);
    Get.back();
  }

  Future<void> toggleTts(BuildContext context) async {
    final postId = post?.postId ?? '';
    final title = post?.title ?? '';

    String contentText = '';
    if (quillController != null) {
      contentText = quillController!.document.toPlainText();
    }

    final fullText = '$title. $contentText';
    await _textToSpeechController.toggle(context,
        text: fullText, postId: postId);
  }

  Future<void> _initData() async {
    final arg = Get.arguments;
    if (arg != null && arg is PostDetailsArgument) {
      postDetailsConfig = arg;
      if (arg.post == null) {
        isPostLoading = true;
        await _fetchPostDetails(postId: arg.postId);
        isPostLoading = false;
      } else {
        post = arg.post;
      }
      if (post != null) {
        _searchReviewRequest.postId = post?.postId;
        _triggerViewPost(postId: post?.postId ?? '');
        await _fetchReviews();
      }
    }
  }

  void onReady() {
    super.onReady();
  }

  Future<void> fetchData() async {
    await Future.wait([
      _fetchReviews(),
      _fetchPostDetails(),
    ]);
  }

  Future<void> _fetchReviews() async {
    if (post == null) return;
    if (reviews.isEmpty) {
      isReviewLoadingValue = true;
    }
    final response =
        await _reviewHttpService.getPostReview(_searchReviewRequest);
    if (response.isSuccess() && response.data != null) {
      reviews = response.data!.items ?? [];
      _reviews.refresh();
    }
    isReviewLoadingValue = false;
  }

  bool isMyPost() {
    String currentUserId = _gc.userInfo()?.accountId ?? '';
    return post?.author?.accountId == currentUserId;
  }

  Future<void> _fetchPostDetails({String? postId}) async {
    LatLng? point = _gc.currentPosition;
    final resp = await _postHttpService.getPostDetails(
      postId ?? post?.postId ?? '',
      lat: point?.latitude,
      lng: point?.longitude,
    );
    if (resp.isSuccess() && resp.data != null) {
      post = resp.data;
    }
  }

  Future<bool> updateLikeStatus({required BuildContext context}) async {
    if (post == null || _likeProcessing) {
      return post?.isLiked ?? false;
    }
    _likeProcessing = true;
    bool isLiked = post?.isLiked ?? false;
    late final BaseResp response;
    if (isLiked) {
      response = await _postHttpService.unlikePost(post?.postId ?? '');
    } else {
      response = await _postHttpService.likePost(post?.postId ?? '');
    }
    _likeProcessing = false;
    if (response.isSuccess() && response.data != null) {
      if (isLiked) {
        post?.likeCount = (post?.likeCount ?? 1) - 1;
        post?.isLiked = false;
      } else {
        post?.likeCount = (post?.likeCount ?? 0) + 1;
        post?.isLiked = true;
      }
      _post.refresh();
      return post?.isLiked ?? false;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
      return post?.isLiked ?? false;
    }
  }

  Future<bool> updateFollowStatus({required BuildContext context}) async {
    String userId = post?.author?.accountId ?? '';
    bool isFollowing = post?.author?.isFollowing ?? false;
    if (post?.author == null || userId.isEmpty || _followProcessing) {
      return isFollowing;
    }
    late final BaseResp response;
    if (isFollowing) {
      response = await _userHttpService.unfollowUser(userId);
    } else {
      response = await _userHttpService.followUser(userId);
    }
    _followProcessing = false;
    if (response.isSuccess() && response.data != null) {
      post?.author?.isFollowing = !isFollowing;
      _post.refresh();
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return post?.author?.isFollowing ?? false;
  }

  Future<void> deleteReview({
    required BuildContext context,
    required String reviewId,
  }) async {
    ProcessingDialog processingDialog = ProcessingDialog.show();
    final resp = await _reviewHttpService.deletePostReview(
      reviewId: reviewId,
      postId: post?.postId ?? '',
    );
    processingDialog.hide();
    if (resp.isSuccess()) {
      fetchData();
      ToastMessage.complete(
        context: context,
        message: S.of(context).reviewDeletedSuccessfully,
      ).show();
    } else {
      ToastMessage.responseError(context: context, resp: resp).show();
    }
  }

  Future<void> _triggerViewPost({
    required String postId,
  }) async {
    await _postHttpService.viewPost(postId);
  }

  Future<bool> updateBookmarkStatus({
    required BuildContext context,
    required PostModel post,
  }) async {
    bool isSaved = post.isSaved == true;
    late final BaseResp response;
    if (isSaved) {
      response = await _postHttpService.unBookmarkPost(post.postId);
    } else {
      response = await _postHttpService.addBookmarkPost(post.postId);
    }
    if (response.isSuccess()) {
      post.isSaved = !isSaved;
      ToastMessage.complete(
        context: context,
        message: post.isSaved == true
            ? S.of(context).addedToBookmarks
            : S.of(context).removedFromBookmarks,
      ).show();
      _post.refresh();
      return post.isSaved == true;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return post.isSaved == true;
  }

  Future<void> navigateToNextPost(BuildContext context) async {
    if (post == null || post?.author?.accountId == null) return;

    final userId = post?.author?.accountId ?? '';
    final currentPostId = post?.postId ?? '';

    if (userId.isEmpty || currentPostId.isEmpty) return;

    isPostLoading = true;

    LatLng? point = _gc.currentPosition;
    final resp = await _postHttpService.getNextPostByUser(
      userId: userId,
      currentPostId: currentPostId,
      lat: point?.latitude,
      lng: point?.longitude,
    );

    if (resp.isSuccess() && resp.data != null) {
      final nextPost = resp.data!;
      post = nextPost;
      _searchReviewRequest.postId = nextPost.postId;
      _triggerViewPost(postId: nextPost.postId);
      await _fetchReviews();
    }
    isPostLoading = false;
  }
}

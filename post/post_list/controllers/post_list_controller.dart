import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:neme/app/core.dart';

class PostListController extends GetxController {
  final GlobalController _gc = GlobalController.instance;
  final PostRepository postRepository = Get.find();
  final PostHttpService _postHttpService = Get.find();
  final UserHttpService _userHttpService = Get.find();
  List<String> _likeProcessing = [];
  List<String> _followProcessing = [];

  void Function(bool isFirstFetchData, List<PostModel>)? onFetchPostDataCompleted;

  late final PagingController<PostModel> pagingController =
      PagingController<PostModel>(
    fetchData: onFetchPostData,
    perPage: AppDefines.defaultPageSize,
  );

  SearchPostRequest _searchPostRequest = SearchPostRequest(
    page: 1,
    perPage: AppDefines.defaultPageSize,
    cursor: null,
  );

  bool isFirstFetchData = true;

  SearchPostRequest get searchRequest => _searchPostRequest;

  bool isMyPost(PostModel post) {
    String currentUserId = _gc.userInfo()?.accountId ?? '';
    return post.author?.accountId == currentUserId;
  }

  void setUser(String? userId) {
    _searchPostRequest.user = userId;
  }

  void setKeyword(String keyword) {
    _searchPostRequest.searchQuery = keyword;
  }

  void setCategory(String categoryId) {
    _searchPostRequest.category = categoryId;
  }

  void setStatus(PostStatus status) {
    _searchPostRequest.status = status;
  }

  void setBadges(List<AccountType>? types) {
    _searchPostRequest.badges = types;
  }

  void setScreenType(AppScreenType? screenType) {
    _searchPostRequest.screenType = screenType;
  }

  void initCurrentLocation() {
    LatLng? currentPos = _gc.currentPosition;
    if (currentPos != null) {
      setLocation(currentPos.latitude, currentPos.longitude);
    }
  }

  void setLocation(
    double lat,
    double lng, {
    int? maxDistance,
  }) {
    _searchPostRequest.lat = lat;
    _searchPostRequest.lng = lng;
    if (maxDistance != null) {
      _searchPostRequest.maxDistance = maxDistance;
    }
  }

  void setMaxDistance(int maxDistance) {
    _searchPostRequest.maxDistance = maxDistance;
  }

  void clearLocation() {
    _searchPostRequest.lat = null;
    _searchPostRequest.lng = null;
    _searchPostRequest.maxDistance = null;
  }

  void clearCategory() {
    _searchPostRequest.category = null;
  }

  void clearKeyword() {
    _searchPostRequest.searchQuery = null;
  }

  void clearAllFilters() {
    clearKeyword();
    clearCategory();
    clearLocation();
  }

  void updateItem(PostModel post) {
    pagingController.updateItem(compare: (it) {
      return it.id == post.id;
    }, update: (it) {
      return post;
    });
  }

  void updateFollowingForAllPosts(String userId, bool isFollowing) {
    pagingController.updateItemsWithCondition(compare: (it) {
      return it.author?.accountId == userId;
    }, update: (it) {
      it.author?.isFollowing = isFollowing;
      return it;
    });
  }

  void removeItem(PostModel post) {
    pagingController.deleteItems(compare: (it) {
      return it.id == post.id;
    });
  }

  void onBlockedUser(PostModel post) {
    pagingController.deleteItems(compare: (it) {
      return it.author?.accountId == post.author?.accountId;
    });
  }

  void resetPage() {
    _searchPostRequest.page = 1;
    _searchPostRequest.cursor = null;
  }

  Future<void> refreshPosts() async {
    await pagingController.triggerRefresh();
  }

  Future<BasePagination<PostModel>> onFetchPostData({
    required int page,
    required int perPage,
    String? cursor,
  }) async {
    if (_searchPostRequest.lat == null || _searchPostRequest.lng == null) {
      initCurrentLocation();
    }
    final response = await postRepository.searchPosts(
      _searchPostRequest
        ..page = page
        ..perPage = perPage
        ..cursor = cursor,
    );
    onFetchPostDataCompleted?.call(isFirstFetchData, response.items ?? []);
    isFirstFetchData = false;
    return response;
  }

  Future<bool> updateLikeStatus({
    required BuildContext context,
    required PostModel post,
  }) async {
    if (_likeProcessing.contains(post.postId)) {
      return post.isLiked ?? false;
    }
    _likeProcessing.add(post.postId);
    bool isLiked = post.isLiked ?? false;
    late final BaseResp response;
    if (isLiked) {
      response = await _postHttpService.unlikePost(post.postId);
    } else {
      response = await _postHttpService.likePost(post.postId);
    }
    _likeProcessing.remove(post.postId);
    if (response.isSuccess() && response.data != null) {
      if (isLiked) {
        post.likeCount = (post.likeCount ?? 1) - 1;
        post.isLiked = false;
      } else {
        post.likeCount = (post.likeCount ?? 0) + 1;
        post.isLiked = true;
      }
      updateItem(post);
      return post.isLiked ?? false;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
      return post.isLiked ?? false;
    }
  }

  Future<bool> updateFollowStatus({
    required BuildContext context,
    required PostModel post,
  }) async {
    String userId = post.author?.accountId ?? '';
    bool isFollowing = post.author?.isFollowing ?? false;
    if (post.author == null ||
        userId.isEmpty ||
        _followProcessing.contains(userId)) {
      return isFollowing;
    }
    _followProcessing.add(userId);
    late final BaseResp response;
    if (isFollowing) {
      response = await _userHttpService.unfollowUser(userId);
    } else {
      response = await _userHttpService.followUser(userId);
    }
    _followProcessing.remove(userId);
    if (response.isSuccess() && response.data != null) {
      post.author?.isFollowing = !isFollowing;
      updateFollowingForAllPosts(userId, post.author?.isFollowing ?? false);
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return post.author?.isFollowing ?? false;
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
      updateItem(post);
      ToastMessage.complete(
        context: context,
        message: post.isSaved == true
            ? S.of(context).addedToBookmarks
            : S.of(context).removedFromBookmarks,
      ).show();
      return post.isSaved == true;
    } else {
      ToastMessage.responseError(context: context, resp: response).show();
    }
    return post.isSaved == true;
  }
}

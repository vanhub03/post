import 'package:neme/app/core.dart';

class PostHttpService extends BaseApiClient {
  Future<BaseResp<BasePagination<PostModel>>> searchPosts(
    SearchPostRequest request,
  ) async {
    return requestPagingObject<PostModel>(
      Method.get,
      AppApi.searchPosts,
      queryParameters: request.toPayload(),
      onDeserialize: (jsonValue) {
        return PostModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<BasePagination<PostModel>>> getMyPosts(
    SearchPostRequest request,
  ) async {
    return requestPagingObject<PostModel>(
      Method.get,
      AppApi.myPosts,
      queryParameters: request.toPayload(),
      onDeserialize: (jsonValue) {
        return PostModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<BasePagination<PostModel>>> getBookmarkPosts(
    SearchPostRequest request,
  ) async {
    return requestPagingObject<PostModel>(
      Method.get,
      AppApi.bookmarkPosts,
      queryParameters: request.toPayload(),
      onDeserialize: (jsonValue) {
        return PostModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<CreatePostResponse>> createPost({
    required CreatePostRequest createPostRequest,
  }) async {
    return request<CreatePostResponse>(
      Method.post,
      AppApi.createPost,
      data: createPostRequest.toRequestPayload(),
      onDeserialize: (jsonValue) {
        return CreatePostResponse.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<CreatePostResponse>> updatePost({
    required String postId,
    required CreatePostRequest postRequest,
  }) async {
    return request<CreatePostResponse>(
      Method.put,
      AppApi.updatePost(postId),
      data: postRequest.toRequestPayload(),
      onDeserialize: (jsonValue) {
        return CreatePostResponse.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<PostModel>> getPostDetails(
    String postId, {
    double? lat,
    double? lng,
  }) async {
    final query = <String, dynamic>{};
    if (lat != null) {
      query['lat'] = lat;
    }
    if (lng != null) {
      query['lng'] = lng;
    }

    return requestObject<PostModel>(
      Method.get,
      AppApi.postDetails(postId),
      queryParameters: query.isNotEmpty ? query : null,
      onDeserialize: (jsonValue) {
        return PostModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<PostModel>> getNextPostByUser({
    required String userId,
    required String currentPostId,
    double? lat,
    double? lng,
  }) async {
    final query = <String, dynamic>{
      'currentPostId': currentPostId,
    };
    if (lat != null) {
      query['lat'] = lat;
    }
    if (lng != null) {
      query['lng'] = lng;
    }

    return requestObject<PostModel>(
      Method.get,
      AppApi.nextPostByUser(userId),
      queryParameters: query,
      onDeserialize: (jsonValue) {
        return PostModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<dynamic>> deletePost(
    String postId,
  ) async {
    return requestObject<dynamic>(
      Method.delete,
      AppApi.postDetails(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> likePost(String postId) async {
    return request<dynamic>(
      Method.post,
      AppApi.postLike(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> unlikePost(String postId) async {
    return request<dynamic>(
      Method.delete,
      AppApi.postLike(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> addBookmarkPost(String postId) async {
    return request<dynamic>(
      Method.post,
      AppApi.bookmarkPost(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> unBookmarkPost(String postId) async {
    return request<dynamic>(
      Method.delete,
      AppApi.bookmarkPost(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> viewPost(String postId) async {
    return request<dynamic>(
      Method.get,
      AppApi.viewPost(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> hidePost(String postId) async {
    return request<dynamic>(
      Method.post,
      AppApi.hidePost(postId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }
}

import 'package:neme/app/core.dart';

class UserHttpService extends BaseApiClient {
  Future<BaseResp<dynamic>> followUser(String userId) async {
    return request<dynamic>(
      Method.post,
      AppApi.followUser(userId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> unfollowUser(String userId) async {
    return request<dynamic>(
      Method.delete,
      AppApi.followUser(userId),
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> blockUser(String userId) async {
    return request<dynamic>(
      Method.post,
      AppApi.blockUser,
      data: {
        'targetUserId': userId,
      },
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> unBlockUser(String userId) async {
    return request<dynamic>(
      Method.post,
      AppApi.unBlockUser,
      data: {
        'targetUserId': userId,
      },
      onDeserialize: (jsonValue) {
        return jsonValue;
      },
    );
  }

  Future<BaseResp<dynamic>> searchUsers(UserRequest data) async {
    return requestPagingObject<UserModel>(
      Method.get,
      AppApi.searchUsers,
      queryParameters: data.toPayload(),
      onDeserialize: (jsonValue) {
        return UserModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<BasePagination<UserModel>>> userFollowing({
    required UserRequest data,
    required String accountId,
  }) async {
    return requestPagingObject<UserModel>(
      Method.get,
      AppApi.userFollowing(accountId),
      queryParameters: data.toPayload(),
      onDeserialize: (jsonValue) {
        return UserModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<BasePagination<UserModel>>> userFollowers({
    required UserRequest data,
    required String accountId,
  }) async {
    return requestPagingObject<UserModel>(
      Method.get,
      AppApi.userFollowers(accountId),
      queryParameters: data.toPayload(),
      onDeserialize: (jsonValue) {
        return UserModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<BasePagination<UserModel>>> blockedUsers({
    required UserRequest data,
  }) async {
    return requestPagingObject<UserModel>(
      Method.get,
      AppApi.blockedUsers,
      queryParameters: data.toPayload(),
      onDeserialize: (jsonValue) {
        return UserModel.fromJson(jsonValue);
      },
    );
  }

  Future<BaseResp<UserModel>> otherProfile({
    required String userId,
  }) async {
    return request<UserModel>(
      Method.get,
      AppApi.otherProfile(userId),
      onDeserialize: (jsonValue) {
        return UserModel.fromJson(jsonValue);
      },
    );
  }
}

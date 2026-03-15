import 'dart:async';

import 'package:neme/app/core.dart';

class DeletePostEventModel {
  DeletePostEventModel({
    required this.postId,
  });

  String postId;
}

class PostRepository extends BaseRepository<PostModel> {
  PostHttpService _postHttpService = Get.find<PostHttpService>();

  final StreamController<DeletePostEventModel> _deletePostEventController =
      StreamController.broadcast();

  Stream<DeletePostEventModel> get deletePostEventStream =>
      _deletePostEventController.stream;

  Future<BasePagination<PostModel>> searchPosts(
    SearchPostRequest request,
  ) async {
    final response = await _postHttpService.searchPosts(request);
    if (response.isSuccess() && response.data != null) {
      return response.data!;
    }
    return BasePagination<PostModel>(
      items: [],
      total: 0,
      page: request.page,
      perPage: request.perPage,
    );
  }

  Future<BasePagination<PostModel>> getMyPosts(
    SearchPostRequest request,
  ) async {
    final response = await _postHttpService.getMyPosts(request);
    if (response.isSuccess() && response.data != null) {
      return response.data!;
    }
    return BasePagination<PostModel>(
      items: [],
      total: 0,
      page: request.page,
      perPage: request.perPage,
    );
  }

  Future<BasePagination<PostModel>> getBookmarkPosts(
    SearchPostRequest request,
  ) async {
    final response = await _postHttpService.getBookmarkPosts(request);
    if (response.isSuccess() && response.data != null) {
      return response.data!;
    }
    return BasePagination<PostModel>(
      items: [],
      total: 0,
      page: request.page,
      perPage: request.perPage,
    );
  }

  Future<void> addDeletePostEventStream(
      {required String postId}) async {
    _deletePostEventController.add(
      DeletePostEventModel(postId: postId),
    );
  }
}

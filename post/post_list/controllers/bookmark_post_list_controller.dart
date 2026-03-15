import 'package:neme/app/core.dart';

class BookmarkPostListController extends PostListController {
  @override
  Future<BasePagination<PostModel>> onFetchPostData({
    required int page,
    required int perPage,
    String? cursor,
  }) async {
    SearchPostRequest request = searchRequest;
    request.page = page;
    request.perPage = perPage;
    request.cursor = cursor;
    final response = await postRepository.getBookmarkPosts(request);
    onFetchPostDataCompleted?.call(isFirstFetchData, response.items ?? []);
    isFirstFetchData = false;
    return response;
  }
  
  @override
   void updateItem(PostModel post) {
    super.updateItem(post);
    if(post.isSaved == false){
      removeItem(post);
    }
  }
}

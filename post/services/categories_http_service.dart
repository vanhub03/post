import 'package:neme/app/core.dart';

class CategoryHttpService extends BaseApiClient {
  Future<BaseResp<BasePagination<CategorySectionModel>>>
      fetchCategoriesFromServer() async {
    return requestPagingObject<CategorySectionModel>(
      Method.get,
      AppApi.getCategories,
      onDeserialize: (jsonValue) {
        return CategorySectionModel.fromJson(jsonValue);
      },
    );
  }
}

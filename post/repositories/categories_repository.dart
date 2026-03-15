import 'package:neme/app/core.dart';

class CategoriesRepository extends BaseRepository<CategorySectionModel> {
  final CategoryHttpService _httpService;

  CategoriesRepository(this._httpService);

  Future<List<CategorySectionModel>> getAllCategories() =>
      isar.categorySectionModels.where().findAll();

  @override
  Future<List<CategorySectionModel>> fetchFromServer() async {
    final response = await _httpService.fetchCategoriesFromServer();
    return response.data?.items ?? [];
  }
}

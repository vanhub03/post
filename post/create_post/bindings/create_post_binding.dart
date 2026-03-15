import 'package:neme/app/core.dart';

class CreatePostBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(GoogleMapHttpService());
    Get.put(CategoryHttpService());
    Get.put(CategoriesRepository(Get.find()));

    Get.put(PostHttpService());

    Get.put(CreatePostController());
  }
}

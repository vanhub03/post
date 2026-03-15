import 'package:neme/app/core.dart';

class PostDetailBinding extends Bindings {
  @override
  void dependencies() {
    final postId = Get.parameters['id'];
    Get.put(ReviewHttpService());
    Get.put(TextToSpeechHttpService());
    Get.put(TextToSpeechController());
    Get.put(PostDetailController(), tag: postId);
  }
}

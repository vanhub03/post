import 'package:neme/app/core.dart';

class PostDetailsResult {
  final PostModel? post;
  final bool isDeleted;
  final bool isBlocked;

  PostDetailsResult({
    required this.post,
    this.isDeleted = false,
    this.isBlocked = false,
  });
}

import 'package:json_annotation/json_annotation.dart';
import 'package:neme/app/core.dart';

part 'post_model.g.dart';

@JsonSerializable()
@Collection()
class PostModel {
  Id get id => postId.fastHash();
  @JsonKey(name: '_id')
  final String postId;
  String? title;
  String? content;
  UserModel? author;
  CategoryEmbeddedModel? category;
  int? reviewCount;
  double? reviewAvgRating;
  int? likeCount;
  int? shareCount;
  int? viewCount;
  PostLocationModel? location;
  @enumerated
  @JsonKey(
    fromJson: postStatusFromJson,
    toJson: postStatusToJson,
    includeToJson: false,
  )
  PostStatus status;
  List<String>? hashTags;
  List<AttachmentModel>? attachments;
  String? searchText;
  String? authorBadge;
  int? authorBadgePriority;
  int? distance;
  bool? isLiked;
  bool? isSaved;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? enableLocationRealtime;
  List<String>? rejectReasons;
  @enumerated
  @JsonKey(
    fromJson: reviewPermissionFromJson,
    toJson: reviewPermissionToJson,
    includeToJson: false,
  )
  ReviewPermissionEnum reviewPermission;

  PostModel({
    required this.postId,
    this.title,
    this.content,
    this.author,
    this.category,
    this.reviewCount,
    this.reviewAvgRating,
    this.likeCount,
    this.shareCount,
    this.viewCount,
    this.location,
    this.status = PostStatus.pending,
    this.hashTags,
    this.attachments,
    this.searchText,
    this.authorBadge,
    this.authorBadgePriority,
    this.distance,
    this.createdAt,
    this.updatedAt,
    this.isLiked,
    this.isSaved,
    this.enableLocationRealtime,
    this.rejectReasons,
    this.reviewPermission = ReviewPermissionEnum.everyone,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostModelToJson(this);

  List<AttachmentModel> postMedias() {
    if (attachments == null) return [];
    attachments!.sort((a, b) => (b.isVideo ? 1 : 0) - (a.isVideo ? 1 : 0));
    return attachments ?? [];
  }

  int numOfImages() {
    if (attachments == null) return 0;
    return attachments!.where((element) => element.isImage).length;
  }

  int numOfVideos() {
    if (attachments == null) return 0;
    return attachments!.where((element) => element.isVideo).length;
  }

  List<String> postMediaUrls({required MediaResolutionType resolution}) {
    if (attachments == null) return [];
    return attachments!
        .map((e) => e.getFilePath(resolution: resolution))
        .toList();
  }
}

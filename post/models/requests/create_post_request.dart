import 'package:json_annotation/json_annotation.dart';
import 'package:neme/app/core.dart';

part 'create_post_request.g.dart';

@JsonSerializable()
class CreatePostRequest {
  String? title;
  String? content;
  List<AttachmentRequest>? attachments;
  String? category;
  PlaceModel? place;
  List<String>? hashTags;
  bool? enableLocationRealtime;
  ReviewPermissionEnum? reviewPermission;

  CreatePostRequest({
    this.title,
    this.content,
    this.attachments,
    this.place,
    this.category,
    this.hashTags,
    this.enableLocationRealtime,
    this.reviewPermission,
  });

  factory CreatePostRequest.fromJson(Map<String, dynamic> json) =>
      _$CreatePostRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePostRequestToJson(this);

  Map<String, dynamic> toRequestPayload() {
    return {
      'title': title,
      'content': content,
      'attachments': attachments?.map((a) => a.toJson()).toList(),
      'location': place?.toJson(),
      'category': category,
      'hashTags': hashTags,
      'enableLocationRealtime': enableLocationRealtime ?? false,
      'reviewPermission': reviewPermission?.key,
    };
  }
}

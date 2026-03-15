import 'package:json_annotation/json_annotation.dart';
import 'package:neme/app/core.dart';

part 'create_post_response.g.dart';

@JsonSerializable()
class CreatePostResponse {
  String? title;

  // session -> verify phone number
  String? sessionId;
  List<PhoneNumberModel>? availablePhoneNumbers;
  bool? shouldVerifyBadgeUser;
  bool? isLimited;
  @enumerated
  @JsonKey(
    fromJson: limitTypeFromJson,
    toJson: limitTypeToJson,
    includeToJson: false,
  )
  LimitTypeEnum limitType;
  int? maxPosts;

  CreatePostResponse({
    this.title,
    this.sessionId,
    this.availablePhoneNumbers,
    this.shouldVerifyBadgeUser,
    this.isLimited,
    this.limitType = LimitTypeEnum.cooldown,
    this.maxPosts,
  });

  factory CreatePostResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatePostResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CreatePostResponseToJson(this);
}

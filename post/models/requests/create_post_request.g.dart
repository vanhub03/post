// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePostRequest _$CreatePostRequestFromJson(Map<String, dynamic> json) =>
    CreatePostRequest(
      title: json['title'] as String?,
      content: json['content'] as String?,
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => AttachmentRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      place: json['place'] == null
          ? null
          : PlaceModel.fromJson(json['place'] as Map<String, dynamic>),
      category: json['category'] as String?,
      hashTags: (json['hashTags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      enableLocationRealtime: json['enableLocationRealtime'] as bool?,
      reviewPermission: $enumDecodeNullable(
          _$ReviewPermissionEnumEnumMap, json['reviewPermission']),
    );

Map<String, dynamic> _$CreatePostRequestToJson(CreatePostRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'content': instance.content,
      'attachments': instance.attachments,
      'category': instance.category,
      'place': instance.place,
      'hashTags': instance.hashTags,
      'enableLocationRealtime': instance.enableLocationRealtime,
      'reviewPermission':
          _$ReviewPermissionEnumEnumMap[instance.reviewPermission],
    };

const _$ReviewPermissionEnumEnumMap = {
  ReviewPermissionEnum.everyone: 'everyone',
  ReviewPermissionEnum.followers: 'followers',
  ReviewPermissionEnum.noReviews: 'noReviews',
};

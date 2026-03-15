// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_post_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePostResponse _$CreatePostResponseFromJson(Map<String, dynamic> json) =>
    CreatePostResponse(
      title: json['title'] as String?,
      sessionId: json['sessionId'] as String?,
      availablePhoneNumbers: (json['availablePhoneNumbers'] as List<dynamic>?)
          ?.map((e) => PhoneNumberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      shouldVerifyBadgeUser: json['shouldVerifyBadgeUser'] as bool?,
      isLimited: json['isLimited'] as bool?,
      limitType: json['limitType'] == null
          ? LimitTypeEnum.cooldown
          : limitTypeFromJson(json['limitType'] as String?),
      maxPosts: (json['maxPosts'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CreatePostResponseToJson(CreatePostResponse instance) =>
    <String, dynamic>{
      'title': instance.title,
      'sessionId': instance.sessionId,
      'availablePhoneNumbers': instance.availablePhoneNumbers,
      'shouldVerifyBadgeUser': instance.shouldVerifyBadgeUser,
      'isLimited': instance.isLimited,
      'maxPosts': instance.maxPosts,
    };

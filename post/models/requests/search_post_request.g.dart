// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_post_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchPostRequest _$SearchPostRequestFromJson(Map<String, dynamic> json) =>
    SearchPostRequest(
      category: json['category'] as String?,
      lat: (json['lat'] as num?)?.toDouble(),
      lng: (json['lng'] as num?)?.toDouble(),
      maxDistance: (json['maxDistance'] as num?)?.toInt(),
      searchQuery: json['searchQuery'] as String?,
      user: json['user'] as String?,
      status: $enumDecodeNullable(_$PostStatusEnumMap, json['status']),
      page: (json['page'] as num?)?.toInt() ?? 1,
      perPage: (json['perPage'] as num?)?.toInt() ?? 12,
      cursor: json['cursor'] as String?,
      screenType:
          $enumDecodeNullable(_$AppScreenTypeEnumMap, json['screenType']),
      badges: (json['badges'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$AccountTypeEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$SearchPostRequestToJson(SearchPostRequest instance) =>
    <String, dynamic>{
      'searchQuery': instance.searchQuery,
      'lat': instance.lat,
      'lng': instance.lng,
      'maxDistance': instance.maxDistance,
      'category': instance.category,
      'user': instance.user,
      'page': instance.page,
      'perPage': instance.perPage,
      'cursor': instance.cursor,
      'screenType': _$AppScreenTypeEnumMap[instance.screenType],
      'status': _$PostStatusEnumMap[instance.status],
      'badges': instance.badges?.map((e) => _$AccountTypeEnumMap[e]!).toList(),
    };

const _$PostStatusEnumMap = {
  PostStatus.pending: 'pending',
  PostStatus.approved: 'approved',
  PostStatus.rejected: 'rejected',
  PostStatus.draft: 'draft',
};

const _$AppScreenTypeEnumMap = {
  AppScreenType.home: 'home',
  AppScreenType.search: 'search',
  AppScreenType.social: 'social',
  AppScreenType.following: 'following',
};

const _$AccountTypeEnumMap = {
  AccountType.normal: 'normal',
  AccountType.verifiedBlue: 'verifiedBlue',
  AccountType.verifiedGold: 'verifiedGold',
};

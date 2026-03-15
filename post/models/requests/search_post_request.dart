import 'package:json_annotation/json_annotation.dart';
import 'package:neme/app/modules/modules.dart';
part 'search_post_request.g.dart';

@JsonSerializable()
class SearchPostRequest {
  String? searchQuery;
  double? lat;
  double? lng;
  int? maxDistance;
  String? category;
  String? user;
  int page;
  int perPage;
  String? cursor;
  AppScreenType? screenType;
  PostStatus? status;
  List<AccountType>? badges;

  SearchPostRequest({
    this.category,
    this.lat,
    this.lng,
    this.maxDistance,
    this.searchQuery,
    this.user,
    this.status,
    this.page = 1,
    this.perPage = 12,
    this.cursor,
    this.screenType,
    this.badges,
  });

  Map<String, dynamic> toJson() => _$SearchPostRequestToJson(this);

  Map<String, dynamic> toPayload() {
    Map<String, dynamic> payload = toJson();
    payload['status'] = status?.id;
    payload['screenType'] = screenType?.name;
    if (badges != null) {
      payload['badges'] = badges!.map((e) => e.key).toList().join(',');
    }
    payload.removeWhere(
      (key, value) => value == null || value == '' || value == 0,
    );
    return payload;
  }
}

enum AppScreenType {
  home,
  search,
  social,
  following;

  const AppScreenType();

  String get name {
    switch (this) {
      case AppScreenType.home:
        return 'home';
      case AppScreenType.search:
        return 'search';
      case AppScreenType.social:
        return 'social';
      case AppScreenType.following:
        return 'following';
    }
  }
}

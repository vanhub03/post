import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

ReviewPermissionEnum reviewPermissionFromJson(String value) {
  for (ReviewPermissionEnum status in ReviewPermissionEnum.values) {
    if (status.key == value) {
      return status;
    }
  }
  return ReviewPermissionEnum.everyone;
}

String reviewPermissionToJson(ReviewPermissionEnum status) {
  return status.toString().split('.').last;
}

enum ReviewPermissionEnum {
  everyone(0),
  followers(1),
  noReviews(2);

  final int type;

  const ReviewPermissionEnum(this.type);

  String get key {
    return switch (this) {
      ReviewPermissionEnum.everyone => 'EVERYONE',
      ReviewPermissionEnum.followers => 'FOLLOWERS',
      ReviewPermissionEnum.noReviews => 'NO_REVIEWS',
    };
  }

  String getTitle(BuildContext context) {
    return switch (this) {
      ReviewPermissionEnum.everyone => S.of(context).everyone,
      ReviewPermissionEnum.followers => S.of(context).followersOnly,
      ReviewPermissionEnum.noReviews => S.of(context).noOne,
    };
  }
}

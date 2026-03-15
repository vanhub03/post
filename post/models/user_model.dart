import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@Embedded()
@JsonSerializable()
class UserModel {
  @JsonKey(name: '_id')
  String? accountId;
  String? countryCode;
  String? phoneNumber;
  String? internationalPhoneNumber;
  String? email;
  @enumerated
  @JsonKey(
    fromJson: userStatusFromJson,
    toJson: userStatusToJson,
    includeToJson: false,
  )
  UserStatus status;
  String? badge;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserProfileModel? userProfile;
  UserSettingModel? userSetting;
  StatisticsModel? statistics;
  List<PhoneNumberModel>? badgePhoneNumbers;
  bool? isFollowing;
  bool? isBlocked;

  UserModel({
    this.accountId,
    this.countryCode,
    this.phoneNumber,
    this.email,
    this.status = UserStatus.activated,
    this.userProfile,
    this.statistics,
    this.badgePhoneNumbers,
    this.badge,
    this.createdAt,
    this.internationalPhoneNumber,
    this.updatedAt,
    this.userSetting,
    this.isFollowing,
    this.isBlocked,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  @ignore
  AccountType get accountType {
    for (AccountType type in AccountType.values) {
      if (type.key == badge?.toLowerCase()) {
        return type;
      }
    }
    return AccountType.normal;
  }

  String get fullName => userProfile?.fullName ?? '';

  String get username => userProfile?.username ?? '';

  String get avatarUrl => userProfile?.avatarUrl ?? '';

  String get bannerUrl => userProfile?.bannerUrl ?? '';

  bool get allowPostPhoneNumber => userSetting?.allowPostPhoneNumber ?? false;

  String get phoneNumberForCall => internationalPhoneNumber ?? '';
}

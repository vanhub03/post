import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:neme/app/core.dart';

enum AccountType {
  normal(0),
  verifiedBlue(1),
  verifiedGold(2);

  final int type;

  const AccountType(this.type);

  String get key {
    return switch (this) {
      AccountType.normal => 'normal',
      AccountType.verifiedBlue => 'blue',
      AccountType.verifiedGold => 'gold',
    };
  }

  String getTitle(BuildContext context) {
    return switch (this) {
      AccountType.normal => '',
      AccountType.verifiedBlue => S.of(context).verifiedBlue,
      AccountType.verifiedGold => S.of(context).verifiedGold,
    };
  }

  Widget getIcon(BuildContext context) {
    return switch (this) {
      AccountType.normal => const SizedBox.shrink(),
      AccountType.verifiedBlue => SvgPicture.asset(AppAsset.verifiedBlueIc),
      AccountType.verifiedGold => SvgPicture.asset(AppAsset.verifiedGoldIc),
    };
  }

  Widget getIconLarge(BuildContext context) {
    return switch (this) {
      AccountType.normal => const SizedBox.shrink(),
      AccountType.verifiedBlue => SvgPicture.asset(
          AppAsset.verifiedBlueIc,
          height: 30,
          width: 30,
        ),
      AccountType.verifiedGold => SvgPicture.asset(
          AppAsset.verifiedGoldIc,
          height: 30,
          width: 30,
        ),
    };
  }

  Widget getIconLargest(BuildContext context) {
    return switch (this) {
      AccountType.normal => const SizedBox.shrink(),
      AccountType.verifiedBlue => SvgPicture.asset(
          AppAsset.verifiedBlueIc,
          height: 60,
          width: 60,
        ),
      AccountType.verifiedGold => SvgPicture.asset(
          AppAsset.verifiedGoldIc,
          height: 60,
          width: 60,
        ),
    };
  }

  Widget getIconTag(BuildContext context) {
    return switch (this) {
      AccountType.normal => const SizedBox.shrink(),
      AccountType.verifiedBlue => SvgPicture.asset(AppAsset.verifiedBlueTagIc),
      AccountType.verifiedGold => SvgPicture.asset(AppAsset.verifiedGoldTagIc),
    };
  }

  int getCountHashTagAllowed() {
    return switch (this) {
      AccountType.normal => 2,
      AccountType.verifiedBlue => 10,
      AccountType.verifiedGold => 10,
    };
  }

  int getMaxPostOneDay() {
    return switch (this) {
      AccountType.normal => 5,
      AccountType.verifiedBlue => 20,
      AccountType.verifiedGold => 100,
    };
  }

  int getTimeLimitPostOneTime() {
    return switch (this) {
      AccountType.normal => 15,
      AccountType.verifiedBlue => 5,
      AccountType.verifiedGold => 0,
    };
  }

  bool canEditPostLocation() {
    return switch (this) {
      AccountType.normal => false,
      AccountType.verifiedBlue => true,
      AccountType.verifiedGold => true,
    };
  }

  bool canEnableRealtimeLocation() {
    return switch (this) {
      AccountType.normal => false,
      AccountType.verifiedBlue => true,
      AccountType.verifiedGold => false,
    };
  }

  Color getColor(BuildContext context) {
    return switch (this) {
      AccountType.normal => Colors.white,
      AccountType.verifiedBlue => Colors.blue,
      AccountType.verifiedGold => Colors.amber,
    };
  }

  Color getBackgroundColor(BuildContext context) {
    if (context.isDarkMode) {
      return switch (this) {
        AccountType.normal => const Color(0xFF1F2837),
        AccountType.verifiedBlue => const Color(0xFF18222D),
        AccountType.verifiedGold => const Color(0xFF3A3021),
      };
    }
    return switch (this) {
      AccountType.normal => Colors.white,
      AccountType.verifiedBlue => Colors.blue.shade50,
      AccountType.verifiedGold => Colors.amber.shade50,
    };
  }
}

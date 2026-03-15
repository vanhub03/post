import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class AuthorAvatarWidget extends StatelessWidget {
  final UserModel? user;
  final double? width;
  final double? height;

  const AuthorAvatarWidget({
    super.key,
    this.user,
    this.width = 36,
    this.height = 36,
  });

  void _goToProfile() {
    if (Get.currentRoute == Routes.otherProfile) {
      return;
    }
    Get.until((route) => route.settings.name != Routes.otherProfile);
    Get.toNamed(
      Routes.otherProfile,
      arguments: user?.accountId ?? '',
      parameters: {
        'id': user?.accountId ?? '',
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _goToProfile,
      child: ClipOval(
        child: (user?.avatarUrl ?? '').isEmpty
            ? Transform.scale(
                scale: 1.2,
                child: PhosphorIcon(
                  PhosphorIconsThin.userCircle,
                  size: width,
                ),
              )
            : CustomImage(
                imageUrl: user?.avatarUrl ?? '',
                width: width,
                height: height,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) {
                  return PhosphorIcon(
                    PhosphorIconsThin.userCircle,
                    size: width,
                  );
                },
              ),
      ),
    );
  }
}

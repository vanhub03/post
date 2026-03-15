import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class AuthorInfoWidget extends StatelessWidget {
  final UserModel? author;
  final DateTime? postTime;
  final int? totalViews;
  final Future<bool> Function()? followOnClick;
  final bool isFollowing;

  const AuthorInfoWidget({
    Key? key,
    required this.author,
    required this.postTime,
    required this.totalViews,
    this.isFollowing = false,
    this.followOnClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AuthorAvatarWidget(user: author),
        Space.horizontal(),
        Expanded(
          child: _buildUsername(context),
        ),
        Space.horizontal(),
        if (followOnClick != null)
          (isFollowing)
              ? ElevatedButton(
                  onPressed: () => followOnClick?.call(),
                  style: AppBtnStyle.elevated(
                    context,
                    sizeType: SizeButtonType.small,
                  ),
                  child: Text(S.of(context).following),
                )
              : OutlinedButton(
                  onPressed: () => followOnClick?.call(),
                  style: AppBtnStyle.outline(
                    context,
                    sizeType: SizeButtonType.small,
                  ),
                  child: Text(S.of(context).follow),
                ),
      ],
    );
  }

  Widget _buildUsername(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileFullNameWidget(
          user: author,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppDateTimeUtils.getTimeAgo(
                context: context,
                dateTime: postTime,
              ),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.appColors.grey.shade500,
                  ),
            ),
            Text(
              totalViews == null
                  ? ''
                  : S
                      .of(context)
                      .viewCount(totalViews.toString().toNumericFormat),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.appColors.grey.shade500,
                  ),
            ),
          ],
        )
      ],
    );
  }
}

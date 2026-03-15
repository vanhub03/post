import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class AccountTypeBadgeWidget extends StatelessWidget {
  final AccountType type;
  final bool? isDisplayTitle;

  const AccountTypeBadgeWidget(
      {super.key, required this.type, this.isDisplayTitle = true});

  @override
  Widget build(BuildContext context) {
    if (type == AccountType.normal) return const SizedBox.shrink();
    final title = type.getTitle(context);
    final icon = type.getIconTag(context);

    final bgColor = switch (type) {
      AccountType.verifiedBlue => context.appColors.secondary,
      AccountType.verifiedGold => context.appColors.warningAlert,
      _ => Colors.transparent,
    };

    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppProperties.horizontalSpace,
          vertical: AppProperties.smallSpace),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppProperties.circleRadius),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          icon,
          if (isDisplayTitle.orFalse()) ...[
            const SizedBox(width: AppProperties.smallSpace),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ]
        ],
      ),
    );
  }
}

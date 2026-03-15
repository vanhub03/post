import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class HashTagItemWidget extends StatelessWidget {
  final String tag;
  final VoidCallback onRemove;

  const HashTagItemWidget({
    super.key,
    required this.tag,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(
          Radius.circular(AppProperties.circleRadius),
        ),
        color: context.appColors.grey.shade200,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppProperties.smallSpace,
        vertical: AppProperties.smallSpace,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('#$tag', style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: context.appColors.grey
          )),
          const SizedBox(width: AppProperties.smallSpace),
          InkWell(
            onTap: onRemove,
            child: PhosphorIcon(
              PhosphorIconsRegular.x,
              color: context.appColors.text,
            ),
          ),
        ],
      ),
    );
  }
}

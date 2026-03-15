import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostCategoryWidget extends StatelessWidget {
  final String category;

  const PostCategoryWidget({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppProperties.smallSpace,
        horizontal: AppProperties.contentMargin,
      ),
      decoration: BoxDecoration(
        color: context.appColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        category,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }
}

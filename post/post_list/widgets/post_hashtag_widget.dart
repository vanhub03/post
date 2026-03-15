import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostHashtagWidget extends StatelessWidget {
  const PostHashtagWidget({
    super.key,
    this.hashTags,
  });

  final List<String>? hashTags;

  @override
  Widget build(BuildContext context) {
    //hashTags?.removeWhere((e) => e.isNotEmpty);
    if (hashTags == null || hashTags!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: AppProperties.lineSpace,
      runSpacing: AppProperties.lineSpace,
      children: hashTags!
          .map(
            (hashtag) => _buildHashtagItem(context, hashtag),
          )
          .toList(),
    );
  }

  Widget _buildHashtagItem(BuildContext context, String hashtag) {
    return Text(
      '#$hashtag',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).primaryColor,
          ),
    );
  }
}

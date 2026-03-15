import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostReviewHistoryView extends StatelessWidget {
  const PostReviewHistoryView({super.key, required this.post});

  final PostModel post;

  @override
  Widget build(BuildContext context) {
    MaterialColor colorScheme = context.appColors.successAlert;
    String statusMessage = '';
    String reviewDescription = 'N/A';
    DateTime? reviewTime = post.updatedAt;
    switch (post.status) {
      case PostStatus.approved:
        colorScheme = context.appColors.successAlert;
        break;
      case PostStatus.pending:
        colorScheme = context.appColors.warningAlert;
        statusMessage = S.of(context).postUnderReview;
        break;
      case PostStatus.rejected:
        colorScheme = context.appColors.errorAlert;
        statusMessage = S.of(context).pleaseReviewTheRules;
        String? rejectReasonsFormatted = post.rejectReasons?.join('\n- ');
        if (rejectReasonsFormatted != null &&
            rejectReasonsFormatted.isNotEmpty) {
          rejectReasonsFormatted = '- $rejectReasonsFormatted';
        } else {
          rejectReasonsFormatted = S.of(context).noReasonProvided;
        }
        reviewDescription = rejectReasonsFormatted;
        break;
      case PostStatus.draft:
        colorScheme = context.appColors.warningAlert;
        statusMessage = S.of(context).draft;
        break;
    }
    return Container(
      margin: AppProperties.contentPadding,
      padding: AppProperties.contentPadding,
      width: double.infinity,
      decoration: BoxDecoration(
        color: colorScheme.shade100,
        borderRadius: BorderRadius.circular(
          AppProperties.circleRadius,
        ),
        border: Border.all(
          color: colorScheme.shade600,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  S.of(context).nemeReplyAt,
                  style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: context.appColors.text),
                  maxLines: 2,
                  textAlign: TextAlign.start,
                ),
              ),
              Space.horizontal(),
              Text(
                AppDateTimeUtils.formatDateTime(reviewTime),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.shade600,
                ),
              ),
            ],
          ),
          Divider(
            height: AppProperties.itemSpace,
            color: colorScheme,
          ),
          Text(
            S.of(context).description,
            style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600, color: context.appColors.text),
          ),
          Text(
            reviewDescription,
            textAlign: TextAlign.start,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.appColors.text,
            ),
          ),
          Divider(
            height: AppProperties.itemSpace,
            color: colorScheme,
          ),
          Text(
            statusMessage,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.appColors.text,
            ),
          ),
        ],
      ),
    );
  }
}

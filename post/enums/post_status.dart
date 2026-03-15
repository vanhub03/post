import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

PostStatus postStatusFromJson(String value) {
  for (PostStatus status in PostStatus.values) {
    if (status.id == value) {
      return status;
    }
  }
  return PostStatus.pending;
}

String postStatusToJson(PostStatus status) {
  return status.toString().split('.').last;
}

enum PostStatus {
  pending,
  approved,
  rejected,
  draft,
}

extension PostStatusExtension on PostStatus {
  String getName(BuildContext context) {
    switch (this) {
      case PostStatus.pending:
        return S.of(context).underReview;
      case PostStatus.approved:
        return S.of(context).approved;
      case PostStatus.rejected:
        return S.of(context).rejected;
      case PostStatus.draft:
        return S.of(context).draft;
    }
  }

  String get id {
    switch (this) {
      case PostStatus.pending:
        return 'PENDING';
      case PostStatus.approved:
        return 'PUBLISHED';
      case PostStatus.rejected:
        return 'REJECTED';
      case PostStatus.draft:
        return 'DRAFT';
    }
  }

  Color getChipBackgroundColor(BuildContext context) {
    switch (this) {
      case PostStatus.pending:
        return context.appColors.warningAlert.shade100;
      case PostStatus.approved:
        return context.appColors.successAlert.shade100;
      case PostStatus.rejected:
        return context.appColors.errorAlert.shade100;
      case PostStatus.draft:
        return context.appColors.warningAlert.shade100;
    }
  }

  Color getChipForeBackgroundColor(BuildContext context) {
    switch (this) {
      case PostStatus.pending:
        return context.appColors.orange;
      case PostStatus.approved:
        return context.appColors.successAlert;
      case PostStatus.rejected:
        return context.appColors.errorAlert;
      case PostStatus.draft:
        return context.appColors.orange;
    }
  }

  bool get isPending => this == PostStatus.pending;
  bool get isApproved => this == PostStatus.approved;
  bool get isRejected => this == PostStatus.rejected;
  bool get isDraft => this == PostStatus.draft;
}

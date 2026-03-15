import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:neme/app/core.dart';

class PartPostReviewView extends GetView<PostDetailController> {
  const PartPostReviewView({Key? key, this.tagId}) : super(key: key);
  final String? tagId;

  @override
  String? get tag => tagId;

  Future<void> _editReviewOnClick(ReviewModel review) async {
    if (controller.post == null) return;
    final result = await Get.toNamed(
      Routes.addReview,
      arguments: ReviewInputArgument(
        post: controller.post!,
        initialReview: review,
      ),
    );
    if (result != null && result == true) {
      ToastMessage.complete(
        context: Get.context!,
        message: S.current.reviewEditedSuccessfully,
      ).show();
      controller.fetchData();
    }
  }

  Future<void> _deleteReviewOnClick(
      BuildContext context, ReviewModel review) async {
    await controller.deleteReview(
      context: context,
      reviewId: review.id,
    );
  }

  Future<void> _seeAllReviewOnClick() async {
    await Get.toNamed(
      Routes.reviews,
      arguments: controller.post,
      parameters: {
        'id': controller.post?.postId ?? '',
      },
    );
    _refreshData();
  }

  Future<void> _addReviewOnClick() async {
    if (controller.post == null) return;
    final res = await Get.toNamed(
      Routes.addReview,
      arguments: ReviewInputArgument(
        post: controller.post!,
      ),
    );
    if (res != null && res == true) {
      ToastMessage.complete(
        context: Get.context!,
        message: S.current.yourReviewHasBeenPostedSuccessfully,
      ).show();
      _refreshData();
    }
  }

  Future<void> _refreshData() async {
    await controller.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return _buildReviewLayout(context);
  }

  Widget _buildReviewLayout(BuildContext context) {
    return Obx(() {
      if (controller.isReviewLoadingValue) {
        return const ShimmerLoading(
          horizontalPadding: AppProperties.contentMargin,
          shimmerItemCount: 2,
          isEnableScroll: false,
        );
      }
      if (controller.reviews.isEmpty) {
        return _buildReviewEmpty(context);
      }
      return _buildReviewList(context, controller.reviews);
    });
  }

  Widget _buildReviewList(BuildContext context, List<ReviewModel> reviews) {
    List<ReviewModel> reviewsDisplay =
        reviews.take(AppDefines.maxReviewsInPostDetails).toList();
    return Padding(
      padding: AppProperties.contentPadding,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: reviewsDisplay.length + 1,
        itemBuilder: (context, index) {
          if (index >= reviewsDisplay.length) {
            return _buildSeeAllReviews(
              context: context,
              isEnableSeeAll:
                  reviews.length > AppDefines.maxReviewsInPostDetails,
            );
          }
          ReviewModel review = reviewsDisplay[index];
          return ReviewItemWidget(
            review: review,
            onEditClicked: () => _editReviewOnClick(review),
            onDeleteClicked: () => _deleteReviewOnClick(context, review),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return const Space(value: AppProperties.itemSpaceMedium);
        },
      ),
    );
  }

  bool _shouldShowWriteReviewButton() {
    if (controller.post == null) return false;
    final reviewPermission = controller.post!.reviewPermission;

    switch (reviewPermission) {
      case ReviewPermissionEnum.everyone:
        return true;
      case ReviewPermissionEnum.noReviews:
        return false;
      case ReviewPermissionEnum.followers:
        return controller.post?.author?.isFollowing == true;
    }
  }

  Widget _buildReviewEmpty(BuildContext context) {
    final shouldShowButton = _shouldShowWriteReviewButton();

    return Padding(
      padding:
          const EdgeInsets.symmetric(vertical: AppProperties.itemSpaceMedium),
      child: EmptyDataWidget(
        icon: SvgPicture.asset(AppAsset.emptyReviewIc),
        text: S.of(context).noReview,
        buttonText: shouldShowButton ? S.of(context).leaveAReview : null,
        buttonAction: shouldShowButton
            ? () {
                _addReviewOnClick();
              }
            : null,
      ),
    );
  }

  Widget _buildSeeAllReviews(
      {required BuildContext context, required bool isEnableSeeAll}) {
    final shouldShowButtonAddReview = _shouldShowWriteReviewButton();

    if (!shouldShowButtonAddReview && !isEnableSeeAll) {
      return const SizedBox.shrink();
    }

    return IntrinsicHeight(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isEnableSeeAll) ...[
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  _seeAllReviewOnClick();
                },
                style: AppBtnStyle.outline(
                  context,
                  isFullWidth: true,
                  sizeType: SizeButtonType.medium,
                ),
                child: Text(
                  S.of(context).seeAllReviews,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            if (shouldShowButtonAddReview) Space.horizontal(),
          ],
          if (shouldShowButtonAddReview)
            Expanded(
              child: ElevatedButton(
                onPressed: _addReviewOnClick,
                style: AppBtnStyle.elevated(
                  context,
                  isFullWidth: true,
                  sizeType: SizeButtonType.medium,
                ),
                child: Text(S.of(context).writeReview),
              ),
            ),
        ],
      ),
    );
  }
}

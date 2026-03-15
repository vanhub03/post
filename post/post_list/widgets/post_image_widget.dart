import 'package:flutter/material.dart';
import 'package:neme/app/core.dart';

class PostImageWidget extends StatelessWidget {
  final List<AttachmentModel> postMedias;
  final AccountType? accountType;
  final PostStatus? postStatus;
  final PostLocationModel? location;
  final VoidCallback? onTap;
  final bool hasTopConner;
  final double height;
  final int numOfImages;
  final int numOfVideos;
  final int? distance;
  final bool isEnablePostStatus;
  final bool isEnableAccountType;
  final bool enableLocationRealtime;
  final String title;
  final VoidCallback? onLocationTap;

  const PostImageWidget({
    super.key,
    required this.postMedias,
    this.numOfImages = 0,
    this.numOfVideos = 0,
    this.accountType,
    this.postStatus,
    this.location,
    this.distance,
    this.onTap,
    this.hasTopConner = true,
    this.height = 160,
    this.isEnableAccountType = true,
    this.isEnablePostStatus = false,
    this.enableLocationRealtime = false,
    this.title = '',
    this.onLocationTap,
  });

  String _getAddressText() {
    if (distance == null) {
      return title;
    }
    return '${title} | ${(distance ?? 0).toString().toNumericFormat}km';
  }

  @override
  Widget build(BuildContext context) {
    AttachmentModel primaryMedia =
        postMedias.isNotEmpty ? postMedias.first : AttachmentModel.empty();
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft:
              Radius.circular(hasTopConner ? AppProperties.circleRadius : 0),
          topRight:
              Radius.circular(hasTopConner ? AppProperties.circleRadius : 0),
        ),
        child: Stack(
          children: [
            _buildMediaBlock(primaryMedia),
            if (isEnableAccountType &&
                accountType != null &&
                accountType != AccountType.normal)
              Positioned(
                top: AppProperties.itemSpace,
                right: AppProperties.itemSpace,
                child: AccountTypeBadgeWidget(
                  type: accountType!,
                  isDisplayTitle: false,
                ),
              ),
            Positioned(
              top: AppProperties.itemSpace,
              right: AppProperties.itemSpace,
              child: _buildPostStatus(context),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 60,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color.fromRGBO(0, 0, 0, 0.9)],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: AppProperties.itemSpace,
              right: AppProperties.itemSpace,
              left: AppProperties.itemSpace,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (location != null) ...[
                    PhosphorIcon(
                      PhosphorIconsRegular.mapPin,
                      color: enableLocationRealtime ? Colors.red : Colors.white,
                    ),
                    const SizedBox(width: AppProperties.smallSpace),
                    Expanded(
                      child: GestureDetector(
                        onTap: onLocationTap,
                        behavior: HitTestBehavior.opaque,
                        child: Text(
                          _getAddressText(),
                          style: Theme.of(context)
                              .primaryTextTheme
                              .titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ] else
                    const Spacer(),
                  const SizedBox(width: AppProperties.smallSpace),
                  _buildNumOfMedia(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row _buildNumOfMedia(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          PhosphorIconsRegular.image,
          color: Theme.of(context).primaryTextTheme.titleMedium?.color,
        ),
        Text(
          '$numOfImages',
          style: Theme.of(context).primaryTextTheme.titleMedium,
        ),
        Space.horizontal(),
        Icon(
          PhosphorIconsRegular.video,
          color: Theme.of(context).primaryTextTheme.titleMedium?.color,
        ),
        Text(
          '$numOfVideos',
          style: Theme.of(context).primaryTextTheme.titleMedium,
        ),
      ],
    );
  }

  Widget _buildMediaBlock(AttachmentModel primaryMedia) {
    if (primaryMedia.isVideo) {
      return CustomVideoThumbnail(
        videoPath: primaryMedia.getFilePath(
          resolution: MediaResolutionType.high,
        ),
        videoThumbnailPath: primaryMedia.getVideoThumbnailPath(),
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
      );
    } else {
      return MultipleResolutionImage(
        imageHighResolutionUrl: primaryMedia.getFilePath(
          resolution: MediaResolutionType.high,
        ),
        imageUrl: primaryMedia.getFilePath(
          resolution: MediaResolutionType.medium,
        ),
        width: double.infinity,
        height: height,
        fit: BoxFit.cover,
      );
    }
  }

  Widget _buildPostStatus(BuildContext context) {
    if (postStatus == null || !isEnablePostStatus) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppProperties.horizontalSpace,
        vertical: AppProperties.smallSpace,
      ),
      decoration: BoxDecoration(
        color: postStatus?.getChipBackgroundColor(context),
        borderRadius: BorderRadius.circular(AppProperties.circleRadius),
      ),
      child: Text(
        postStatus!.getName(context),
        style: Theme.of(context).primaryTextTheme.titleSmall?.copyWith(
              color: postStatus?.getChipForeBackgroundColor(context),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

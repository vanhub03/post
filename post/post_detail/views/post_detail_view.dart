import 'package:neme/app/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill_extensions/flutter_quill_extensions.dart';

class PostDetailView extends GetView<PostDetailController> {
  PostDetailView({Key? key, this.tagId}) : super(key: key);
  final String? tagId;

  final RxBool _isSwipingRightToLeft = false.obs;

  @override
  String? get tag => tagId;

  Future<void> _showOptionsMenu(BuildContext context, PostModel? post) async {
    if (post == null) return;
    final tag = post.postId;
    Get.put(PostOptionController(), tag: tag);
    await showAppBottomSheet(
      title: S.of(context).features,
      body: PostOptionsWidget(
        isMyPost: controller.isMyPost(),
        post: post,
        isEnablePostOptions: post.status == PostStatus.approved,
        onUpdate: (updatedPost) => controller.post = updatedPost,
        onDelete: () => _popWithResult(isDeleted: true),
        onHidePost: () => _popWithResult(isBlocked: true),
      ),
    );
    Get.delete<PostOptionController>(tag: tag);
  }

  Future<void> _onRefresh() => controller.fetchData();

  void _goToDirection(PostModel post) {
    Get.toNamed(
      Routes.postDirection,
      arguments: DirectionInput(
        post: post,
        autoDirection: false,
      ),
    );
  }

  void _openMediaViewer(List<AttachmentModel> attachments) {
    Get.toNamed(
      Routes.mediaViewer,
      arguments: MediaViewModel(
        mediaData: attachments,
        mediaViewType: MediaViewType.mediaHorizontalList,
      ),
    );
  }

  void _popWithResult({bool isDeleted = false, bool isBlocked = false}) {
    Get.back(
      result: PostDetailsResult(
        post: controller.post,
        isDeleted: isDeleted,
        isBlocked: isBlocked,
      ),
    );
  }

  String _addressText(PostModel post) {
    final locationName = post.location?.name ?? '';
    if (post.distance == null) return locationName;
    final distance = (post.distance ?? 0).toString().toNumericFormat;
    return '$locationName | ${distance}km';
  }

  void _showVoiceSelection(BuildContext context) {
    showAppBottomSheet(
      title: S.of(context).voiceSelection,
      body: Obx(() => VoiceSelectionWidget(
            currentVoice: controller.ttsController.selectedTtsVoice.value,
            onVoiceSelected: controller.selectTtsVoice,
          )),
    );
  }

  Future<bool> _bookmarkOnClick(PostModel post, BuildContext context) async {
    return await controller.updateBookmarkStatus(
      context: context,
      post: post,
    );
  }

  void _chatOnClick(PostModel post, BuildContext context) {
    Get.toNamed(
      Routes.chatBox,
      arguments: ChatInputArgument(user: post.author),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => PopScope(
          canPop: !_isSwipingRightToLeft.value,
          onPopInvokedWithResult: (didPop, result) async {
            if (!didPop || result == null) _popWithResult();
          },
          child: NemePageLayout(
            title: controller.post?.title ?? '',
            titleSpacing: 2,
            leadingCustom: IconButton(
              icon: const Icon(PhosphorIconsRegular.caretLeft),
              onPressed: _popWithResult,
            ),
            actions: [
              IconButton(
                icon: const Icon(PhosphorIconsRegular.dotsThreeVertical),
                onPressed: () => _showOptionsMenu(context, controller.post),
              ),
            ],
            body: _buildBody(context),
          ),
        ));
  }

  Widget _buildBody(BuildContext context) {
    return Obx(() {
      if (controller.isPostLoading) {
        return const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppProperties.contentMargin,
          ),
          child: StartLoadingWidget(),
        );
      }
      if (controller.post == null) {
        return EmptyDataWidget(
          text: S.of(context).postNotFoundDescription,
        );
      }
      return _buildDataBody(context);
    });
  }

  Widget _buildDataBody(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (details) {
        _isSwipingRightToLeft.value = false;
      },
      onHorizontalDragUpdate: (details) {
        if (details.primaryDelta != null && details.primaryDelta! < -10) {
          _isSwipingRightToLeft.value = true;
        } else if (details.primaryDelta != null && details.primaryDelta! > 10) {
          _isSwipingRightToLeft.value = false;
        }
      },
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) {
          _isSwipingRightToLeft.value = false;
          return;
        }

        // Swipe from right to left - Next post
        if (details.primaryVelocity! < -500) {
          _isSwipingRightToLeft.value = false;
          controller.navigateToNextPost(context);
        }
        // Swipe from left to right - Back
        else if (details.primaryVelocity! > 500) {
          _isSwipingRightToLeft.value = false;
          _popWithResult();
        } else {
          _isSwipingRightToLeft.value = false;
        }
      },
      child: RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() => _buildPostLayout(controller.post!, context)),
              if (controller.post!.status == PostStatus.approved)
                PartPostReviewView(
                  tagId: tagId,
                ),
              if (controller.post!.status != PostStatus.approved)
                PostReviewHistoryView(post: controller.post!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostLayout(PostModel post, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        PostImageWidget(
          postMedias: post.postMedias(),
          accountType: post.author?.accountType,
          numOfImages: post.numOfImages(),
          numOfVideos: post.numOfVideos(),
          postStatus: post.status,
          hasTopConner: false,
          isEnablePostStatus: post.status != PostStatus.approved,
          isEnableAccountType: post.status == PostStatus.approved,
          enableLocationRealtime: post.enableLocationRealtime.orFalse(),
          height: Get.width * .5,
          onTap: () => _openMediaViewer(post.postMedias()),
        ),
        const Space(value: AppProperties.itemSpace),
        _buildPostBody(
          context: context,
          post: post,
        ),
      ],
    );
  }

  Widget _buildPostBody({
    required BuildContext context,
    required PostModel post,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppProperties.contentMargin,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthorInfoWidget(
            author: post.author,
            postTime: post.createdAt,
            totalViews: post.viewCount,
            isFollowing: post.author?.isFollowing ?? false,
            followOnClick: controller.isMyPost()
                ? null
                : () => controller.updateFollowStatus(context: context),
          ),
          const Space(value: AppProperties.smallSpace),
          InkWell(
            onTap: () {
              _goToDirection(post);
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                PhosphorIcon(
                  PhosphorIconsRegular.mapPin,
                  color: context.appColors.grey.shade500,
                ),
                Space.horizontal(),
                Expanded(
                  child: Text(
                    _addressText(post),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.appColors.grey.shade500,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const Space(value: AppProperties.smallSpace),
          _buildPostContent(context: context, post: post),
          const Space(value: AppProperties.smallSpace),
          PostCategoryWidget(
            category: post.category?.name ?? 'N/A',
          ),
          const Space(value: AppProperties.lineSpace),
          PostBottomActionWidget(
            post: post,
            onLikeTap: post.status == PostStatus.approved
                ? () => controller.updateLikeStatus(context: context)
                : null,
            onSaved: () async => _bookmarkOnClick(post, context),
            onChatTap: controller.isMyPost()
                ? null
                : () => _chatOnClick(post, context),
          ),
          const Space(),
        ],
      ),
    );
  }

  Widget _buildPostContent({
    required BuildContext context,
    required PostModel post,
  }) {
    final theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          post.title.nullToEmpty,
          style: theme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const Space(value: AppProperties.smallSpace),
        _buildTtsControl(context: context),
        const Space(value: AppProperties.smallSpace),

        if (controller.quillController != null)
          QuillEditor.basic(
            controller: controller.quillController!,
            config: QuillEditorConfig(
              showCursor: false,
              padding: EdgeInsets.zero,
              embedBuilders: FlutterQuillEmbeds.editorBuilders(
                imageEmbedConfig: QuillEditorImageEmbedConfig(
                  imageProviderBuilder: (BuildContext context, String imageUrl) {
                    String fullNetworkUrl = imageUrl;
                    if (!imageUrl.startsWith('http')) {
                      fullNetworkUrl = 'https://storage.googleapis.com/neme-dev-assets/$imageUrl';
                    }
                    return NetworkImage(fullNetworkUrl);
                  },
                ),
                videoEmbedConfig: QuillEditorVideoEmbedConfig(
                  customVideoBuilder: (String videoUrl, bool readOnly) {
                    String fullNetworkUrl = videoUrl;
                    if (!videoUrl.startsWith('http')) {
                      fullNetworkUrl = 'https://storage.googleapis.com/neme-dev-assets/$videoUrl';
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CustomVideoThumbnail(
                          videoPath: fullNetworkUrl,
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
              customStyles: DefaultStyles(
                paragraph: DefaultTextBlockStyle(
                  theme.bodyMedium!.copyWith(
                    height: 1.5,
                  ),
                  const HorizontalSpacing(0, 0),
                  const VerticalSpacing(0, 0),
                  const VerticalSpacing(0, 0),
                  null,
                ),
              ),
            ),
          )
        else
          const SizedBox(),

        const Space(value: AppProperties.smallSpace),
        PostHashtagWidget(hashTags: post.hashTags),
      ],
    );
  }

  Widget _buildTtsControl({required BuildContext context}) {
    final theme = Theme.of(context).textTheme;
    final ttsController = controller.ttsController;

    return Obx(() {
      final isPlaying = ttsController.isTtsPlaying.value;
      final isPaused = ttsController.isTtsPaused.value;
      final isLoading = ttsController.isTtsLoading.value;
      final voiceName =
          ttsController.selectedTtsVoice.value.displayName(context);

      PhosphorIconData icon;
      if (isPlaying) {
        icon = PhosphorIconsRegular.pauseCircle;
      } else if (isPaused) {
        icon = PhosphorIconsRegular.playCircle;
      } else {
        icon = PhosphorIconsRegular.playCircle;
      }

      return Row(
        children: [
          InkWell(
            onTap: isLoading ? null : () => controller.toggleTts(context),
            borderRadius: BorderRadius.circular(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isLoading)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  PhosphorIcon(
                    icon,
                    size: 20,
                  ),
                const SizedBox(width: 4),
                Text(
                  S.of(context).listenToPost,
                  style: theme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppProperties.itemSpaceMedium),
          InkWell(
            onTap: () => _showVoiceSelection(context),
            borderRadius: BorderRadius.circular(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const PhosphorIcon(
                  PhosphorIconsRegular.microphone,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  voiceName,
                  style: theme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 2),
                const PhosphorIcon(
                  PhosphorIconsRegular.caretDown,
                  size: 16,
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:neme/app/core.dart';
import 'package:flutter/material.dart';
import 'package:textfield_tags/textfield_tags.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_quill_extensions/flutter_quill_extensions.dart';
import 'dart:io';

class CreatePostView extends HomeSubView<CreatePostController> {
  const CreatePostView({Key? key}) : super(key: key);

  Future<void> _publishPost(BuildContext context) async {
    final result = await controller.createPost(context);
    if (result == null) return;

    if (result.isLimited.orFalse()) {
      _showMessageConfirmPost(context);
      return;
    }

    final shouldVerify = result.shouldVerifyBadgeUser.orFalse();
    if (!shouldVerify) {
      Get.back(result: true);
      return;
    }
    SessionManager.instance.updateSessionHeader(result.sessionId);

    final phoneNumbers = result.availablePhoneNumbers ?? const [];
    bool verifyResult = await Get.toNamed(
      Routes.verifyOtpStep,
      arguments: VerifyOtpStepArgument(
        availablePhoneNumbers: phoneNumbers,
        primaryPhoneNumber: null,
        otpType: OtpStepType.publishPost,
      ),
    );

    if (verifyResult.orFalse()) {
      Get.back(result: true);
    }
  }

  Future<void> _getLocation() async {
    final selectedPlace = await Get.toNamed(
      Routes.pinMapPicker,
      arguments: controller.postLocation,
    ) as PlaceModel?;
    if (selectedPlace != null) {
      controller.setPostLocation(selectedPlace);
    }
  }

  void _showMessageConfirmPost(BuildContext context) {
    final accountType = controller.userAccountType;
    final minutes = accountType.getTimeLimitPostOneTime();
    final maxPosts = accountType.getMaxPostOneDay();

    final message = switch (accountType) {
      AccountType.normal => S.of(context).postLimitMessageNormalAccount(
            minutes,
            maxPosts,
          ),
      AccountType.verifiedBlue => S.of(context).postLimitMessageBlueAccount(
            minutes,
            maxPosts,
          ),
      AccountType.verifiedGold => '',
    };

    if (message.isEmpty) return;

    Get.dialog(
      CommonConfirmationDialog(
        title: S.of(context).confirm,
        type: DialogType.warning,
        isShowCancelButton: false,
        confirmTitle: S.of(context).ok,
        content: message,
        onYes: () async {
          Navigator.of(context).pop();
        },
      ),
    );
  }

  void _chooseCategory(BuildContext context) {
    showAppBottomSheet(
        context: context,
        title: S.of(context).chooseCategories,
        body: ChooseCategoryWidget(
          categorySelected: controller.categorySelected,
          categorySections: controller.categories,
          languageCode: controller.languageCode(),
          onCategorySelected: (category) {
            controller.selectCategory(category);
            Navigator.of(context).pop();
          },
        ));
  }

  void _enableRealtimeLocationOnClicked() {
    controller.isEnableRealtimeLocation = !controller.isEnableRealtimeLocation;
  }

  @override
  Widget build(BuildContext context) {
    return NemePageLayout(
      title: controller.isEditing()
          ? S.of(context).editPost
          : S.of(context).createPost,
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.only(
          top: AppProperties.contentMargin,
          bottom: AppProperties.itemSpaceLargest,
          right: AppProperties.contentMargin,
          left: AppProperties.contentMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Space(value: AppProperties.smallSpace),
          TextFieldInput(
            isRequired: true,
            inputController: controller.titleController,
            labelText: S.of(context).servicesInformation,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            hintText: S.of(context).enterServicesInformation,
            maxLines: 1,
            isAllowEmoji: true,
            showCounterText: true,
            maxLength: AppDefines.maxPostTitleLength,
            validator: (value) {
              return ValidatorUtils.getMessageValidTitle(context, value);
            },
          ),
          const Space(value: AppProperties.itemSpaceMedium),
          Text(S.of(context).content, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          //editor frame
        Container(
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.transparent
                : Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor,
            border: Border.all(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white24
                  : context.appColors.grey.shade300,
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          clipBehavior: Clip.hardEdge,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: QuillSimpleToolbar(
                  controller: controller.quillController,
                  config: QuillSimpleToolbarConfig(
                    showBoldButton: true,
                    showItalicButton: true,
                    showUnderLineButton: false,
                    showStrikeThrough: false,
                    showColorButton: false,
                    showBackgroundColorButton: false,
                    showClearFormat: false,
                    showAlignmentButtons: false,
                    showHeaderStyle: false,
                    showListNumbers: false,
                    showListBullets: false,
                    showListCheck: false,
                    showCodeBlock: false,
                    showQuote: false,
                    showIndent: false,
                    showLink: false,
                    showUndo: false,
                    showRedo: false,
                    showDirection: false,
                    showFontFamily: false,
                    showFontSize: false,
                    showSearchButton: false,
                    showInlineCode: false,
                    showSubscript: false,
                    showSuperscript: false,
                    multiRowsDisplay: false,
                    customButtons: [
                      QuillToolbarCustomButtonOptions(
                        icon: ListenableBuilder(
                          listenable: controller.quillController,
                          builder: (context, child) {
                            final style = controller.quillController.getSelectionStyle();
                            final alignValue = style.attributes[Attribute.align.key]?.value;

                            IconData currentIcon = Icons.format_align_left_rounded;

                            if (alignValue == 'center') {
                              currentIcon = Icons.format_align_center_rounded;
                            } else if (alignValue == 'right') {
                              currentIcon = Icons.format_align_right_rounded;
                            } else if (alignValue == 'justify') {
                              currentIcon = Icons.format_align_justify_rounded;
                            }

                            return Icon(currentIcon);
                          },
                        ),
                        onPressed: () {
                          _showAlignmentBottomSheet(context);
                        },
                      ),
                    ],
                    buttonOptions: QuillSimpleToolbarButtonOptions(
                      base: QuillToolbarBaseButtonOptions(
                        iconTheme: QuillIconTheme(
                          iconButtonSelectedData: IconButtonData(
                            style: IconButton.styleFrom(
                              backgroundColor: context.appColors.primary.withOpacity(0.1),
                              foregroundColor: context.appColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          iconButtonUnselectedData: IconButtonData(
                            style: IconButton.styleFrom(
                              foregroundColor: context.appColors.grey.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                      bold: const QuillToolbarToggleStyleButtonOptions(
                        iconData: Icons.format_bold_rounded,
                      ),
                      italic: const QuillToolbarToggleStyleButtonOptions(
                        iconData: Icons.format_italic_rounded,
                      ),
                    ),
                    embedButtons: FlutterQuillEmbeds.toolbarButtons(
                      imageButtonOptions: QuillToolbarImageButtonOptions(
                        childBuilder: (dynamic options, dynamic extraOptions) {
                          return IconButton(
                            icon: const Icon(Icons.add_photo_alternate_outlined),
                            style: IconButton.styleFrom(
                              foregroundColor: context.appColors.grey.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              LogUtils.d("handleImageButton");
                              controller.handleImageButton();
                            },
                          );
                        },
                      ),
                      videoButtonOptions: QuillToolbarVideoButtonOptions(
                        childBuilder: (dynamic options, dynamic extraOptions) {
                          return IconButton(
                            icon: const Icon(Icons.smart_display_outlined),
                            style: IconButton.styleFrom(
                              foregroundColor: context.appColors.grey.shade700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              LogUtils.d("handleVideoButton");
                              controller.handleVideoButton();
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),

              Divider(
                height: 1,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white24
                    : context.appColors.grey.shade300,
              ),

              SizedBox(
                height: 300,
                child: QuillEditor.basic(
                  controller: controller.quillController,
                  config: QuillEditorConfig(
                    placeholder: S.of(context).enterContent,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    embedBuilders: FlutterQuillEmbeds.editorBuilders(
                      imageEmbedConfig: QuillEditorImageEmbedConfig(
                        imageProviderBuilder: (BuildContext context, String imageUrl) {
                          if (controller.localMediaMap.containsKey(imageUrl)) {
                            String localPath = controller.localMediaMap[imageUrl]!;
                            return FileImage(File(localPath));
                          }

                          String fullNetworkUrl = imageUrl;
                          if (!imageUrl.startsWith('http')) {
                            fullNetworkUrl = 'https://storage.googleapis.com/neme-dev-assets/$imageUrl';
                          }

                          return NetworkImage(fullNetworkUrl);
                        },
                      ),
                      videoEmbedConfig: QuillEditorVideoEmbedConfig(
                        customVideoBuilder: (String videoUrl, bool readOnly) {
                          if (controller.localMediaMap.containsKey(videoUrl)) {
                            String localPath = controller.localMediaMap[videoUrl]!;
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CustomVideoThumbnail(
                                  videoPath: localPath,
                                  width: double.infinity,
                                  height: 200,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                height: 200,
                                width: double.infinity,
                                color: Colors.black87,
                                child: const Center(
                                  child: Icon(Icons.play_circle_fill, color: Colors.white70, size: 50),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    customStyles: DefaultStyles(
                      paragraph: DefaultTextBlockStyle(
                        Theme.of(context).textTheme.bodyMedium!.copyWith(
                          height: 1.5,
                        ),
                        const HorizontalSpacing(0, 0),
                        const VerticalSpacing(0, 0),
                        const VerticalSpacing(0, 0),
                        null,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
          // TextFieldInput(
          //   isRequired: true,
          //   inputController: controller.contentController,
          //   labelText: S.of(context).content,
          //   autoValidateMode: AutovalidateMode.onUserInteraction,
          //   hintText: S.of(context).enterContent,
          //   textFieldType: TextFieldType.multiLine,
          //   maxLines: 5,
          //   isAllowEmoji: true,
          //   minLines: 5,
          //   showCounterText: true,
          //   maxLength: AppDefines.maxPostContentLength,
          //   validator: (value) {
          //     return ValidatorUtils.getMessageValidContent(context, value);
          //   },
          // ),
          const Space(value: AppProperties.itemSpaceMedium),
          Obx(
            () => TextFieldInput(
              readOnly: true,
              isRequired: true,
              inputController: controller.locationController,
              labelText: S.of(context).location,
              suffixIcon: Obx(() {
                if (controller.isLocationGetting) {
                  return SizedBox(
                    width: 36,
                    height: 36,
                    child: Center(
                      child: SpinKitChasingDots(
                        size: 36,
                        color: context.appColors.primary,
                      ),
                    ),
                  );
                } else {
                  return const PhosphorIcon(PhosphorIconsRegular.gpsFix);
                }
              }),
              autoValidateMode: AutovalidateMode.onUserInteraction,
              hintText: S.of(context).setLocation,
              maxLines: 3,
              minLines: 1,
              enabled: controller.isEnableLocationEditing,
              onTap: () async {
                _getLocation();
              },
            ),
          ),
          Obx(() {
            if (controller.isEnableLocationEditing == false) {
              return Padding(
                padding: const EdgeInsets.only(top: AppProperties.smallSpace),
                child: Text(
                  S.of(context).upgradeYourAccountToEditTheLocation,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: context.appColors.grey.shade500),
                ),
              );
            }
            return const SizedBox();
          }),
          const Space(value: AppProperties.itemSpaceWithLabelInput),
          TextFieldInput(
            isRequired: true,
            inputController: controller.categoryController,
            labelText: S.of(context).categories,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            hintText: S.of(context).chooseCategories,
            maxLines: 1,
            suffixIcon: const PhosphorIcon(PhosphorIconsRegular.caretRight),
            readOnly: true,
            onTap: () async {
              _chooseCategory(context);
            },
          ),
          const Space(value: AppProperties.itemSpaceMedium),
          Text(
            S.of(context).addHashtag,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Space(value: AppProperties.itemSpaceMedium),
          _buildInputHasTag(context),
          _buildHashTagNote(context),
          // const Space(value: AppProperties.itemSpaceMedium),
          // Text(
          //   S.of(context).addImagesOrVideo,
          //   style: Theme.of(context).textTheme.titleMedium,
          // ),
          // const Space(value: AppProperties.itemSpaceMedium),
          // MediaInputView(
          //   controller: controller.mediaInputController,
          // ),
          if (controller.userAccountType.canEnableRealtimeLocation()) ...[
            const Space(value: AppProperties.itemSpaceMedium),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    S.of(context).enableRealtimeLocation,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Obx(
                  () => CupertinoSwitch(
                    value: controller.isEnableRealtimeLocation,
                    thumbIcon: WidgetStatePropertyAll(
                      Icon(
                        controller.isEnableRealtimeLocation
                            ? PhosphorIconsRegular.check
                            : PhosphorIconsRegular.x,
                        size: 16,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    onChanged: (value) => _enableRealtimeLocationOnClicked(),
                  ),
                ),
              ],
            ),
            const Space(),
            Text(
              S.of(context).realtimeLocationDescription,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: context.appColors.grey.shade500),
            ),
          ],
          const Space(value: AppProperties.itemSpaceMedium),
          _buildHighlightedText(context),
          const Space(value: AppProperties.smallSpace),
          Obx(() {
            final selectedPermission = controller.reviewPermission;
            return _buildReviewPermissionOptions(context, selectedPermission);
          }),
          const Space(value: AppProperties.itemSpaceMedium),
          Obx(
            () => ElevatedButton(
              onPressed:
                  controller.isFormValid ? () => _publishPost(context) : null,
              style: AppBtnStyle.elevated(context, isFullWidth: true),
              child: Text(
                controller.isEditing()
                    ? S.of(context).updatePost
                    : S.of(context).publishPost,
              ),
            ),
          ),
          const Space(value: AppProperties.itemSpace),
        ],
      ),
    );
  }
  void _showAlignmentBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: context.appColors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                _buildAlignItem(ctx, S.of(context).alignLeft, PhosphorIconsRegular.textAlignLeft, null),
                _buildAlignItem(ctx, S.of(context).alignCenter, PhosphorIconsRegular.textAlignCenter, Attribute.centerAlignment),
                _buildAlignItem(ctx, S.of(context).alignRight, PhosphorIconsRegular.textAlignRight, Attribute.rightAlignment),
                _buildAlignItem(ctx, S.of(context).alignJustify, PhosphorIconsRegular.textAlignJustify, Attribute.justifyAlignment),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAlignItem(BuildContext context, String title, IconData icon, Attribute? attribute) {
    return ListTile(
      leading: PhosphorIcon(icon, color: context.appColors.grey.shade700),
      title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
      onTap: () {
        if (attribute == null) {
          controller.quillController.formatSelection(Attribute.clone(Attribute.align, null));
        } else {
          controller.quillController.formatSelection(attribute);
        }
        Navigator.pop(context);
      },
    );
  }

  Widget _buildInputHasTag(BuildContext context) {
    return TextFieldTags<String>(
      textfieldTagsController: controller.stringTagController,
      textSeparators: const [' ', ',', '\n', '\t', '#'],
      initialTags: controller.editingPost?.hashTags,
      validator: (String tag) {
        if (controller.stringTagController.getTags != null) {
          final error = ValidatorUtils.getMessageValidHashtag(
            context: context,
            accountType: controller.userAccountType,
            tag: tag,
            tagList: controller.stringTagController.getTags!,
          );
          return error == null ? null : '';
        }
        return null;
      },
      inputFieldBuilder: (context, inputFieldValues) {
        return AnimatedBuilder(
          animation: inputFieldValues.focusNode,
          builder: (context, child) {
            final isFocused = inputFieldValues.focusNode.hasFocus;

            final theme = Theme.of(context);
            final inputTheme = theme.inputDecorationTheme;

            return GestureDetector(
              onTap: () {
                inputFieldValues.focusNode.requestFocus();
              },
              child: InputDecorator(
                isFocused: isFocused,
                decoration: const InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ).applyDefaults(inputTheme).copyWith(
                      filled: true,
                      fillColor: theme.brightness == Brightness.dark
                          ? Colors.transparent
                          : inputTheme.fillColor,
                    ),
                child: Wrap(
                  runSpacing: 8,
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ...inputFieldValues.tags.map((String tag) {
                      return HashTagItemWidget(
                        tag: tag.replaceAll('#', ''),
                        onRemove: () => inputFieldValues.onTagRemoved(tag),
                      );
                    }).toList(),
                    IntrinsicWidth(
                      child: TextField(
                        controller: inputFieldValues.textEditingController,
                        focusNode: inputFieldValues.focusNode,
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.textTheme.bodyMedium?.color),
                        decoration: InputDecoration(
                          hintText: inputFieldValues.tags.isEmpty
                              ? S.of(context).enterHashTag
                              : null,
                          hintStyle: inputTheme.hintStyle,
                          filled: false,
                          fillColor: Colors.transparent,
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          isDense: true,
                        ),
                        onChanged: inputFieldValues.onTagChanged,
                        onSubmitted: inputFieldValues.onTagSubmitted,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildHashTagNote(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppProperties.smallSpace),
        Text(
          '${S.of(context).maxHashtagLengthAllowed(AppDefines.maxCharacterHashTag)}',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: context.appColors.grey.shade500),
        ),
        const SizedBox(height: AppProperties.navigationBarElevation),
        Text(
          '${S.of(context).maxHashtagsAllowed(controller.userAccountType.getCountHashTagAllowed())}',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: context.appColors.grey.shade500),
        )
      ],
    );
  }

  Widget _buildHighlightedText(BuildContext context) {
    final prefix = S.of(context).whoCanWriteReviewsOnThisPostPrefix;
    final highlight = S.of(context).whoCanWriteReviewsOnThisPostHighlight;
    final suffix = S.of(context).whoCanWriteReviewsOnThisPostSuffix;
    final baseStyle = Theme.of(context).textTheme.titleMedium;
    final highlightColor = context.appColors.primary;

    return buildHighlightedText(
      prefix: prefix,
      highlight: highlight,
      suffix: suffix,
      baseStyle: baseStyle,
      highlightColor: highlightColor,
    );
  }

  Widget _buildReviewPermissionOptions(
      BuildContext context, ReviewPermissionEnum selectedPermission) {
    return Wrap(
      spacing: AppProperties.itemSpace,
      runSpacing: AppProperties.itemSpace,
      children: ReviewPermissionEnum.values.map((permission) {
        final isSelected = permission == selectedPermission;
        return ChoiceChip(
          label: Text(permission.getTitle(context)),
          selected: isSelected,
          onSelected: (selected) {
            if (selected) {
              controller.reviewPermission = permission;
            }
          },
          side: BorderSide.none,
        );
      }).toList(),
    );
  }
}

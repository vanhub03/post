import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:neme/app/core.dart';
import 'package:textfield_tags/textfield_tags.dart';
import 'package:flutter_quill/flutter_quill.dart';

class CreatePostController extends HomeSubController {
  final PlaceRepository _placeRepository = Get.find();
  final PostHttpService _postHttpService = Get.find();
  final CategoriesRepository _categoriesRepository = Get.find();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final StringTagController stringTagController = StringTagController();
  final MediaInputController mediaInputController = MediaInputController(
    isRequired: false,
    imageUploadType: UploadType.postImage,
    videoUploadType: UploadType.postVideo,
    maxImages: AppDefines.maxPostPhotos,
    maxVideos: AppDefines.maxPostVideos,
  );
  late QuillController quillController;

  RxBool _isFormValid = false.obs;

  bool get isFormValid => _isFormValid.value;

  final _isLocationGetting = false.obs;

  bool get isLocationGetting => _isLocationGetting.value;

  set isLocationGetting(bool val) => _isLocationGetting.value = val;

  final _isEnableLocationEditing = false.obs;

  bool get isEnableLocationEditing => _isEnableLocationEditing.value;

  set isEnableLocationEditing(bool val) => _isEnableLocationEditing.value = val;

  PlaceModel? postLocation;
  List<CategorySectionModel> categories = [];
  CategoryModel? categorySelected;
  final _isEnableRealtimeLocation = false.obs;

  bool get isEnableRealtimeLocation => _isEnableRealtimeLocation.value;

  set isEnableRealtimeLocation(bool val) =>
      _isEnableRealtimeLocation.value = val;

  final _reviewPermission = ReviewPermissionEnum.everyone.obs;
  ReviewPermissionEnum get reviewPermission => _reviewPermission.value;

  set reviewPermission(ReviewPermissionEnum val) {
    _reviewPermission.value = val;
  }

  PostModel? editingPost;

  AccountModel? get _currentUser => GlobalController.instance.userInfo();

  AccountType get userAccountType =>
      _currentUser?.accountType ?? AccountType.normal;

  @override
  void onInit() {
    final arg = Get.arguments;
    // If arg is PostModel, then it's edit post
    if (arg != null && arg is PostModel) {
      editingPost = arg;
      _initPostEditing();
    }else{
      quillController = QuillController.basic();
    }

    titleController.addListener(() {
      _checkValid();
    });
    quillController.addListener(() {
      _checkValid();
    });
    locationController.addListener(() {
      _checkValid();
    });
    mediaInputController.onValidator = (val) {
      _checkValid();
    };
    _getCategories();
    super.onInit();
  }

  @override
  void onReady() {
    if (!isEditing() || postLocation == null) {
      _checkPositionAvailable();
    } else {
      isEnableLocationEditing = userAccountType.canEditPostLocation();
    }
    super.onReady();
  }

  String? languageCode() {
    return AppLanguageController.instance.currentCountryCode;
  }

  void _initPostEditing() {
    titleController.text = editingPost?.title ?? '';

    String content = editingPost?.content ?? '';
    try{
      if(content.trim().startsWith('[{')){
        var json = jsonDecode(content);
        quillController = QuillController(
            document: Document.fromJson(json),
            selection: const TextSelection.collapsed(offset: 0)
        );
      }else {
        quillController = QuillController.basic();
        if (content.isNotEmpty) {
          quillController.document.insert(0, content);
        }
      }
    }catch(e){
      quillController = QuillController.basic();
    }

    locationController.text = editingPost?.location?.name ?? '';
    postLocation = editingPost?.location?.toPlaceModel();
    isEnableRealtimeLocation = editingPost?.enableLocationRealtime ?? false;
    reviewPermission =
        editingPost?.reviewPermission ?? ReviewPermissionEnum.everyone;
    if (editingPost?.attachments != null) {
      List<MediaModel> medias = editingPost!.attachments!
          .map(
            (e) => e.toMediaModel(
              videoUploadType: UploadType.postVideo,
              imageUploadType: UploadType.postImage,
            ),
          )
          .toList();
      mediaInputController.setMedias(medias);
    }
    _checkValid();
  }

  bool isEditing() {
    return editingPost != null;
  }

  void _checkValid() {
    bool isContentValid = quillController.document.length > 1;
    _isFormValid.value = titleController.text.isNotEmpty &&
        isContentValid &&
        categorySelected != null &&
        postLocation != null &&
        mediaInputController.isMediaValid();
  }

  void setPostLocation(PlaceModel location) {
    postLocation = location;
    locationController.text = location.getAddressDisplay();
  }

  Future<void> handleImageButton() async {
    final context = Get.context;
    if (context == null) return;

    showModalBottomSheet(
      context: context,
      builder: (ctx) => AppMediaPicker(
        controller: MediaPickerController(
          config: PickerConfig(
            allowMultiple: true,
            type: MediaPickerType.image,
            selectCount: AppDefines.maxPostPhotosPerSelect,
            enablePhotoCompress: true,
            limitPhotoSizeInMb: AppDefines.limitPhotoSizeInMb,
          ),
          onMediaPicker: (files) async {
            Navigator.of(ctx).pop();
            if (files.isEmpty) return;

            if (files.length == 1 && files.first.path != null) {
              final cropResult = await Get.toNamed(
                Routes.imageEditor,
                arguments: EditorInput(
                  filePath: files.first.path!,
                  pageTitle: S.of(context).imageEditor,
                ),
              );

              if (cropResult != null && cropResult is EditorOutput) {
                ProcessingDialog processingDialog = ProcessingDialog.show();

                await _uploadAndInsertToQuill(
                  filePath: cropResult.filePath,
                  uploadType: UploadType.postImage,
                  isImage: true,
                );

                processingDialog.hide();
              }
            }
            else {
              ProcessingDialog processingDialog = ProcessingDialog.show();
              for (var file in files) {
                if (file.path != null) {
                  await _uploadAndInsertToQuill(
                    filePath: file.path!,
                    uploadType: UploadType.postImage,
                    isImage: true,
                  );
                }
              }
              processingDialog.hide();
            }
          },
        ),
        title: S.of(context).addImages,
      ),
    );
  }

  Future<void> handleVideoButton() async {
    final context = Get.context;
    if (context == null) return;

    showModalBottomSheet(
      context: context,
      builder: (ctx) => AppMediaPicker(
        controller: MediaPickerController(
          config: PickerConfig(
            allowMultiple: true,
            type: MediaPickerType.video,
            selectCount: AppDefines.maxPostVideos,
            enableVideoCompress: true,
            limitVideoSizeInMb: AppDefines.limitVideoSizeInMb,
          ),
          onMediaPicker: (files) async {
            Navigator.of(ctx).pop();

            if (files.isNotEmpty) {
              ProcessingDialog processingDialog = ProcessingDialog.show();

              for (var file in files) {
                if (file.path != null) {
                  await _uploadAndInsertToQuill(
                    filePath: file.path!,
                    uploadType: UploadType.postVideo,
                    isImage: false,
                  );
                }
              }
              processingDialog.hide();
            }
          },
        ),
        title: S.of(context).addVideo,
      ),
    );
  }

  final Map<String, String> localMediaMap = {};

  Future<void> _uploadAndInsertToQuill({
    required String filePath,
    required UploadType uploadType,
    required bool isImage,
  }) async {
    try {
      final uploadResult = await FileUploadHelper().uploadFile(
        path: filePath,
        type: uploadType,
      );

      if (uploadResult.success && uploadResult.key != null) {
        String blobName = uploadResult.key!.replaceAll(r'\', '/');
        localMediaMap[blobName] = filePath;

        final index = quillController.selection.baseOffset;
        final length = quillController.selection.extentOffset - index;
        int insertIndex = (index < 0) ? quillController.document.length : index;

        quillController.replaceText(
          insertIndex,
          length,
          isImage ? BlockEmbed.image(blobName) : BlockEmbed.video(blobName),
          null,
        );
        quillController.document.insert(insertIndex + 1, '\n');
        quillController.moveCursorToPosition(insertIndex + 2);

        _checkValid();
      } else {
        ToastMessage.error(context: Get.context!, message: uploadResult.message ?? S.current.uploadFailed).show();
      }
    } catch (e) {
      LogUtils.e("Quill upload error: $e");
    }
  }

  Future<void> _getCategories() async {
    categories = await _categoriesRepository.getAllCategories();
    if (editingPost?.category?.id != null) {
      for (final section in categories) {
        final found = section.categories?.firstWhereOrNull(
          (cat) => cat.categoryId == editingPost?.category?.id,
        );
        if (found != null) {
          categorySelected = found;
          break;
        }
      }
    }
    if (categorySelected != null) {
      selectCategory(categorySelected!);
    }
  }

  void selectCategory(CategoryModel category) {
    categorySelected = category;
    categoryController.text = category.getTranslatedName(languageCode());
    _checkValid();
  }

  Future<CreatePostResponse?> createPost(BuildContext context) async {
    ProcessingDialog processingDialog = ProcessingDialog.show();

    String extractCleanBlobName(String rawData) {
      String safeData = rawData.replaceAll(r'\', '/');
      if (!safeData.startsWith('http')) return safeData;
      try {
        final uri = Uri.parse(safeData);
        final match = RegExp(RegexPattern.checkMediaOnPost.toString()).firstMatch(uri.path);
        if (match != null) {
          return match.group(0) ?? safeData;
        }
      } catch (e) {
        LogUtils.e("Error on parse url: $e");
      }
      return safeData;
    }

    var delta = quillController.document.toDelta();
    List<AttachmentRequest> postAttachments = [];

    final List<Map<String, dynamic>> cleanDeltaJson = [];

    for (final op in delta.toList()) {
      final Map<String, dynamic> opJson = op.toJson();

      if (op.isInsert && op.data is Map) {
        final data = op.data as Map;
        if (data.containsKey('image')) {
          final cleanUrl = extractCleanBlobName(data['image']);
          postAttachments.add(AttachmentRequest(blobName: cleanUrl, type: 'IMAGE'));
          (opJson['insert'] as Map)['image'] = cleanUrl;
        } else if (data.containsKey('video')) {
          final cleanUrl = extractCleanBlobName(data['video']);
          postAttachments.add(AttachmentRequest(blobName: cleanUrl, type: 'VIDEO'));
          (opJson['insert'] as Map)['video'] = cleanUrl;
        }
      }

      cleanDeltaJson.add(opJson);
    }
    String contentJson = jsonEncode(cleanDeltaJson);
    final createPostRequest = CreatePostRequest(
      title: titleController.text.trim(),
      content: contentJson,
      category: categorySelected?.categoryId ?? '',
      place: postLocation,
      hashTags: stringTagController.getTags,
      enableLocationRealtime: isEnableRealtimeLocation,
      reviewPermission: reviewPermission,
      attachments: postAttachments,
    );

    final BaseResp<CreatePostResponse> response;
    if (isEditing()) {
      response = await _postHttpService.updatePost(
        postId: editingPost?.postId ?? '',
        postRequest: createPostRequest,
      );
    } else {
      response = await _postHttpService.createPost(
        createPostRequest: createPostRequest,
      );
    }

    processingDialog.hide();

    if (response.isSuccess() && response.data != null) {
      return response.data;
    }

    String errorMsg = response.errorMsg ?? S.of(context).createPostFailed;
    ToastMessage.error(context: context, message: errorMsg).show();
    return null;
  }

  @override
  void onClose() {
    titleController.dispose();
    quillController.dispose();
    categoryController.dispose();
    locationController.dispose();
    stringTagController.dispose();
    super.onClose();
  }

  Future<void> _checkPositionAvailable() async {
    final pos = await GeolocatorUtils.getCurrentPosition(
      Get.context!,
      isEnableGotoAppSetting: true,
    );

    if (pos == null) {
      await Get.dialog(
        CommonConfirmationDialog(
          title: S.current.locationRequired,
          content: S.current.pleaseEnableLocationServices,
          type: DialogType.warning,
          isShowCancelButton: true,
          confirmTitle: S.current.retry,
          cancelTitle: S.current.cancel,
          onYes: _checkPositionAvailable,
          onNo: () => Get.back(),
        ),
        barrierDismissible: false,
      );
      return;
    }

    await _initPosition(LatLng(pos.latitude, pos.longitude));
  }

  Future<void> _initPosition(LatLng currentPos) async {
    isLocationGetting = true;
    final place = await _placeRepository.getPlaceByLatLng(currentPos);
    if (place != null) {
      setPostLocation(place);
    } else {
      await Get.dialog(
        CommonConfirmationDialog(
          title: S.current.locationRequired,
          content: S.current.notAbleToDetectYourLocation,
          type: DialogType.error,
          confirmTitle: S.current.back,
          onYes: () {
            Get.back();
          },
        ),
        barrierDismissible: false,
      );
    }
    isEnableLocationEditing = userAccountType.canEditPostLocation();
    isLocationGetting = false;
  }
}

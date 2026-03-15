import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attachment_model.g.dart';

@Embedded()
@JsonSerializable()
class AttachmentModel {
  String? blobName;
  @enumerated
  @JsonKey(fromJson: mediaFileTypeFromJson, toJson: mediaFileTypeToJson)
  MediaFileType type;
  String? publicUrl;
  String? publicThumbnailUrl;
  String? publicSmallThumbnailUrl;
  String? publicMediumThumbnailUrl;
  String? publicResizedUrl;

  AttachmentModel({
    this.blobName,
    this.type = MediaFileType.image,
    this.publicUrl,
    this.publicThumbnailUrl,
    this.publicSmallThumbnailUrl,
    this.publicMediumThumbnailUrl,
    this.publicResizedUrl,
  });

  factory AttachmentModel.fromJson(Map<String, dynamic> json) =>
      _$AttachmentModelFromJson(json);

  factory AttachmentModel.empty() => AttachmentModel(
        blobName: '',
        type: MediaFileType.image,
        publicUrl: AppAsset.placeholder,
      );

  Map<String, dynamic> toJson() => _$AttachmentModelToJson(this);

  MediaModel toMediaModel({
    UploadType videoUploadType = UploadType.postVideo,
    UploadType imageUploadType = UploadType.postImage,
  }) {
    return MediaModel(
      id: const Uuid().v4(),
      key: blobName,
      type: type,
      filePath: publicUrl ?? AppAsset.placeholder,
      uploadType: isVideo ? videoUploadType : imageUploadType,
      uploadStatus: FileUploadStatus.success,
    );
  }

  int get id => (blobName ?? publicUrl ?? '').fastHash();

  bool get isImage {
    return type == MediaFileType.image;
  }

  bool get isVideo {
    return type == MediaFileType.video;
  }

  String getFileName() {
    return blobName?.split('/').last ?? '';
  }

  String getFileExtension() {
    return blobName?.split('.').last ?? '';
  }

  String getFilePath({required MediaResolutionType resolution}) {
    if (isVideo) {
      return publicUrl ?? '';
    }
    String path = '';
    if (isImage) {
      switch (resolution) {
        case MediaResolutionType.small:
          path = publicSmallThumbnailUrl ?? '';
          break;
        case MediaResolutionType.medium:
          path = publicMediumThumbnailUrl ?? '';
          break;
        case MediaResolutionType.high:
          path = publicResizedUrl ?? '';
          break;
      }
    }
    return path.isNotEmpty ? path : publicUrl ?? '';
  }

  String getVideoThumbnailPath() {
    return publicThumbnailUrl ?? '';
  }
}

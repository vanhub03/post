import 'package:json_annotation/json_annotation.dart';

part 'attachment_request.g.dart';

@JsonSerializable()
class AttachmentRequest {
  String? blobName;
  String? type;

  AttachmentRequest({
    this.blobName,
    this.type,
  });

  factory AttachmentRequest.fromJson(Map<String, dynamic> json) =>
      _$AttachmentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentRequestToJson(this);
}

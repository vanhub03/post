// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentRequest _$AttachmentRequestFromJson(Map<String, dynamic> json) =>
    AttachmentRequest(
      blobName: json['blobName'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$AttachmentRequestToJson(AttachmentRequest instance) =>
    <String, dynamic>{
      'blobName': instance.blobName,
      'type': instance.type,
    };

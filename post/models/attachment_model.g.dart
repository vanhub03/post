// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_model.dart';

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const AttachmentModelSchema = Schema(
  name: r'AttachmentModel',
  id: -8084269828876908559,
  properties: {
    r'blobName': PropertySchema(
      id: 0,
      name: r'blobName',
      type: IsarType.string,
    ),
    r'id': PropertySchema(
      id: 1,
      name: r'id',
      type: IsarType.long,
    ),
    r'isImage': PropertySchema(
      id: 2,
      name: r'isImage',
      type: IsarType.bool,
    ),
    r'isVideo': PropertySchema(
      id: 3,
      name: r'isVideo',
      type: IsarType.bool,
    ),
    r'publicMediumThumbnailUrl': PropertySchema(
      id: 4,
      name: r'publicMediumThumbnailUrl',
      type: IsarType.string,
    ),
    r'publicResizedUrl': PropertySchema(
      id: 5,
      name: r'publicResizedUrl',
      type: IsarType.string,
    ),
    r'publicSmallThumbnailUrl': PropertySchema(
      id: 6,
      name: r'publicSmallThumbnailUrl',
      type: IsarType.string,
    ),
    r'publicThumbnailUrl': PropertySchema(
      id: 7,
      name: r'publicThumbnailUrl',
      type: IsarType.string,
    ),
    r'publicUrl': PropertySchema(
      id: 8,
      name: r'publicUrl',
      type: IsarType.string,
    ),
    r'type': PropertySchema(
      id: 9,
      name: r'type',
      type: IsarType.byte,
      enumMap: _AttachmentModeltypeEnumValueMap,
    )
  },
  estimateSize: _attachmentModelEstimateSize,
  serialize: _attachmentModelSerialize,
  deserialize: _attachmentModelDeserialize,
  deserializeProp: _attachmentModelDeserializeProp,
);

int _attachmentModelEstimateSize(
  AttachmentModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.blobName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.publicMediumThumbnailUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.publicResizedUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.publicSmallThumbnailUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.publicThumbnailUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.publicUrl;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _attachmentModelSerialize(
  AttachmentModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.blobName);
  writer.writeLong(offsets[1], object.id);
  writer.writeBool(offsets[2], object.isImage);
  writer.writeBool(offsets[3], object.isVideo);
  writer.writeString(offsets[4], object.publicMediumThumbnailUrl);
  writer.writeString(offsets[5], object.publicResizedUrl);
  writer.writeString(offsets[6], object.publicSmallThumbnailUrl);
  writer.writeString(offsets[7], object.publicThumbnailUrl);
  writer.writeString(offsets[8], object.publicUrl);
  writer.writeByte(offsets[9], object.type.index);
}

AttachmentModel _attachmentModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = AttachmentModel(
    blobName: reader.readStringOrNull(offsets[0]),
    publicMediumThumbnailUrl: reader.readStringOrNull(offsets[4]),
    publicResizedUrl: reader.readStringOrNull(offsets[5]),
    publicSmallThumbnailUrl: reader.readStringOrNull(offsets[6]),
    publicThumbnailUrl: reader.readStringOrNull(offsets[7]),
    publicUrl: reader.readStringOrNull(offsets[8]),
    type: _AttachmentModeltypeValueEnumMap[reader.readByteOrNull(offsets[9])] ??
        MediaFileType.image,
  );
  return object;
}

P _attachmentModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readStringOrNull(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    case 9:
      return (_AttachmentModeltypeValueEnumMap[reader.readByteOrNull(offset)] ??
          MediaFileType.image) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _AttachmentModeltypeEnumValueMap = {
  'image': 0,
  'video': 1,
  'audio': 2,
};
const _AttachmentModeltypeValueEnumMap = {
  0: MediaFileType.image,
  1: MediaFileType.video,
  2: MediaFileType.audio,
};

extension AttachmentModelQueryFilter
    on QueryBuilder<AttachmentModel, AttachmentModel, QFilterCondition> {
  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'blobName',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'blobName',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'blobName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'blobName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'blobName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'blobName',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      blobNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'blobName',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      idEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      idGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      idLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      idBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      isImageEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isImage',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      isVideoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isVideo',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'publicMediumThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'publicMediumThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'publicMediumThumbnailUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'publicMediumThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'publicMediumThumbnailUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicMediumThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicMediumThumbnailUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'publicMediumThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'publicResizedUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'publicResizedUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'publicResizedUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'publicResizedUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'publicResizedUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicResizedUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicResizedUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'publicResizedUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'publicSmallThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'publicSmallThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'publicSmallThumbnailUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'publicSmallThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'publicSmallThumbnailUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicSmallThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicSmallThumbnailUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'publicSmallThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'publicThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'publicThumbnailUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'publicThumbnailUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'publicThumbnailUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'publicThumbnailUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicThumbnailUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'publicThumbnailUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'publicUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'publicUrl',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'publicUrl',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'publicUrl',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'publicUrl',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'publicUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      publicUrlIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'publicUrl',
        value: '',
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      typeEqualTo(MediaFileType value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      typeGreaterThan(
    MediaFileType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      typeLessThan(
    MediaFileType value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'type',
        value: value,
      ));
    });
  }

  QueryBuilder<AttachmentModel, AttachmentModel, QAfterFilterCondition>
      typeBetween(
    MediaFileType lower,
    MediaFileType upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'type',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension AttachmentModelQueryObject
    on QueryBuilder<AttachmentModel, AttachmentModel, QFilterCondition> {}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentModel _$AttachmentModelFromJson(Map<String, dynamic> json) =>
    AttachmentModel(
      blobName: json['blobName'] as String?,
      type: json['type'] == null
          ? MediaFileType.image
          : mediaFileTypeFromJson(json['type'] as String),
      publicUrl: json['publicUrl'] as String?,
      publicThumbnailUrl: json['publicThumbnailUrl'] as String?,
      publicSmallThumbnailUrl: json['publicSmallThumbnailUrl'] as String?,
      publicMediumThumbnailUrl: json['publicMediumThumbnailUrl'] as String?,
      publicResizedUrl: json['publicResizedUrl'] as String?,
    );

Map<String, dynamic> _$AttachmentModelToJson(AttachmentModel instance) =>
    <String, dynamic>{
      'blobName': instance.blobName,
      'type': mediaFileTypeToJson(instance.type),
      'publicUrl': instance.publicUrl,
      'publicThumbnailUrl': instance.publicThumbnailUrl,
      'publicSmallThumbnailUrl': instance.publicSmallThumbnailUrl,
      'publicMediumThumbnailUrl': instance.publicMediumThumbnailUrl,
      'publicResizedUrl': instance.publicResizedUrl,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPostModelCollection on Isar {
  IsarCollection<PostModel> get postModels => this.collection();
}

const PostModelSchema = CollectionSchema(
  name: r'PostModel',
  id: -5360925514997875557,
  properties: {
    r'attachments': PropertySchema(
      id: 0,
      name: r'attachments',
      type: IsarType.objectList,
      target: r'AttachmentModel',
    ),
    r'author': PropertySchema(
      id: 1,
      name: r'author',
      type: IsarType.object,
      target: r'UserModel',
    ),
    r'authorBadge': PropertySchema(
      id: 2,
      name: r'authorBadge',
      type: IsarType.string,
    ),
    r'authorBadgePriority': PropertySchema(
      id: 3,
      name: r'authorBadgePriority',
      type: IsarType.long,
    ),
    r'category': PropertySchema(
      id: 4,
      name: r'category',
      type: IsarType.object,
      target: r'CategoryEmbeddedModel',
    ),
    r'content': PropertySchema(
      id: 5,
      name: r'content',
      type: IsarType.string,
    ),
    r'createdAt': PropertySchema(
      id: 6,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'distance': PropertySchema(
      id: 7,
      name: r'distance',
      type: IsarType.long,
    ),
    r'enableLocationRealtime': PropertySchema(
      id: 8,
      name: r'enableLocationRealtime',
      type: IsarType.bool,
    ),
    r'hashTags': PropertySchema(
      id: 9,
      name: r'hashTags',
      type: IsarType.stringList,
    ),
    r'isLiked': PropertySchema(
      id: 10,
      name: r'isLiked',
      type: IsarType.bool,
    ),
    r'isSaved': PropertySchema(
      id: 11,
      name: r'isSaved',
      type: IsarType.bool,
    ),
    r'likeCount': PropertySchema(
      id: 12,
      name: r'likeCount',
      type: IsarType.long,
    ),
    r'location': PropertySchema(
      id: 13,
      name: r'location',
      type: IsarType.object,
      target: r'PostLocationModel',
    ),
    r'postId': PropertySchema(
      id: 14,
      name: r'postId',
      type: IsarType.string,
    ),
    r'rejectReasons': PropertySchema(
      id: 15,
      name: r'rejectReasons',
      type: IsarType.stringList,
    ),
    r'reviewAvgRating': PropertySchema(
      id: 16,
      name: r'reviewAvgRating',
      type: IsarType.double,
    ),
    r'reviewCount': PropertySchema(
      id: 17,
      name: r'reviewCount',
      type: IsarType.long,
    ),
    r'reviewPermission': PropertySchema(
      id: 18,
      name: r'reviewPermission',
      type: IsarType.byte,
      enumMap: _PostModelreviewPermissionEnumValueMap,
    ),
    r'searchText': PropertySchema(
      id: 19,
      name: r'searchText',
      type: IsarType.string,
    ),
    r'shareCount': PropertySchema(
      id: 20,
      name: r'shareCount',
      type: IsarType.long,
    ),
    r'status': PropertySchema(
      id: 21,
      name: r'status',
      type: IsarType.byte,
      enumMap: _PostModelstatusEnumValueMap,
    ),
    r'title': PropertySchema(
      id: 22,
      name: r'title',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 23,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'viewCount': PropertySchema(
      id: 24,
      name: r'viewCount',
      type: IsarType.long,
    )
  },
  estimateSize: _postModelEstimateSize,
  serialize: _postModelSerialize,
  deserialize: _postModelDeserialize,
  deserializeProp: _postModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'UserModel': UserModelSchema,
    r'UserProfileModel': UserProfileModelSchema,
    r'UserSettingModel': UserSettingModelSchema,
    r'StatisticsModel': StatisticsModelSchema,
    r'PhoneNumberModel': PhoneNumberModelSchema,
    r'CategoryEmbeddedModel': CategoryEmbeddedModelSchema,
    r'PostLocationModel': PostLocationModelSchema,
    r'AddressEmbeddedModel': AddressEmbeddedModelSchema,
    r'AttachmentModel': AttachmentModelSchema
  },
  getId: _postModelGetId,
  getLinks: _postModelGetLinks,
  attach: _postModelAttach,
  version: '3.3.0-dev.3',
);

int _postModelEstimateSize(
  PostModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final list = object.attachments;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        final offsets = allOffsets[AttachmentModel]!;
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount +=
              AttachmentModelSchema.estimateSize(value, offsets, allOffsets);
        }
      }
    }
  }
  {
    final value = object.author;
    if (value != null) {
      bytesCount += 3 +
          UserModelSchema.estimateSize(
              value, allOffsets[UserModel]!, allOffsets);
    }
  }
  {
    final value = object.authorBadge;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.category;
    if (value != null) {
      bytesCount += 3 +
          CategoryEmbeddedModelSchema.estimateSize(
              value, allOffsets[CategoryEmbeddedModel]!, allOffsets);
    }
  }
  {
    final value = object.content;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final list = object.hashTags;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final value = object.location;
    if (value != null) {
      bytesCount += 3 +
          PostLocationModelSchema.estimateSize(
              value, allOffsets[PostLocationModel]!, allOffsets);
    }
  }
  bytesCount += 3 + object.postId.length * 3;
  {
    final list = object.rejectReasons;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount += value.length * 3;
        }
      }
    }
  }
  {
    final value = object.searchText;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.title;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _postModelSerialize(
  PostModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObjectList<AttachmentModel>(
    offsets[0],
    allOffsets,
    AttachmentModelSchema.serialize,
    object.attachments,
  );
  writer.writeObject<UserModel>(
    offsets[1],
    allOffsets,
    UserModelSchema.serialize,
    object.author,
  );
  writer.writeString(offsets[2], object.authorBadge);
  writer.writeLong(offsets[3], object.authorBadgePriority);
  writer.writeObject<CategoryEmbeddedModel>(
    offsets[4],
    allOffsets,
    CategoryEmbeddedModelSchema.serialize,
    object.category,
  );
  writer.writeString(offsets[5], object.content);
  writer.writeDateTime(offsets[6], object.createdAt);
  writer.writeLong(offsets[7], object.distance);
  writer.writeBool(offsets[8], object.enableLocationRealtime);
  writer.writeStringList(offsets[9], object.hashTags);
  writer.writeBool(offsets[10], object.isLiked);
  writer.writeBool(offsets[11], object.isSaved);
  writer.writeLong(offsets[12], object.likeCount);
  writer.writeObject<PostLocationModel>(
    offsets[13],
    allOffsets,
    PostLocationModelSchema.serialize,
    object.location,
  );
  writer.writeString(offsets[14], object.postId);
  writer.writeStringList(offsets[15], object.rejectReasons);
  writer.writeDouble(offsets[16], object.reviewAvgRating);
  writer.writeLong(offsets[17], object.reviewCount);
  writer.writeByte(offsets[18], object.reviewPermission.index);
  writer.writeString(offsets[19], object.searchText);
  writer.writeLong(offsets[20], object.shareCount);
  writer.writeByte(offsets[21], object.status.index);
  writer.writeString(offsets[22], object.title);
  writer.writeDateTime(offsets[23], object.updatedAt);
  writer.writeLong(offsets[24], object.viewCount);
}

PostModel _postModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PostModel(
    attachments: reader.readObjectList<AttachmentModel>(
      offsets[0],
      AttachmentModelSchema.deserialize,
      allOffsets,
      AttachmentModel(),
    ),
    author: reader.readObjectOrNull<UserModel>(
      offsets[1],
      UserModelSchema.deserialize,
      allOffsets,
    ),
    authorBadge: reader.readStringOrNull(offsets[2]),
    authorBadgePriority: reader.readLongOrNull(offsets[3]),
    category: reader.readObjectOrNull<CategoryEmbeddedModel>(
      offsets[4],
      CategoryEmbeddedModelSchema.deserialize,
      allOffsets,
    ),
    content: reader.readStringOrNull(offsets[5]),
    createdAt: reader.readDateTimeOrNull(offsets[6]),
    distance: reader.readLongOrNull(offsets[7]),
    enableLocationRealtime: reader.readBoolOrNull(offsets[8]),
    hashTags: reader.readStringList(offsets[9]),
    isLiked: reader.readBoolOrNull(offsets[10]),
    isSaved: reader.readBoolOrNull(offsets[11]),
    likeCount: reader.readLongOrNull(offsets[12]),
    location: reader.readObjectOrNull<PostLocationModel>(
      offsets[13],
      PostLocationModelSchema.deserialize,
      allOffsets,
    ),
    postId: reader.readString(offsets[14]),
    rejectReasons: reader.readStringList(offsets[15]),
    reviewAvgRating: reader.readDoubleOrNull(offsets[16]),
    reviewCount: reader.readLongOrNull(offsets[17]),
    reviewPermission: _PostModelreviewPermissionValueEnumMap[
            reader.readByteOrNull(offsets[18])] ??
        ReviewPermissionEnum.everyone,
    searchText: reader.readStringOrNull(offsets[19]),
    shareCount: reader.readLongOrNull(offsets[20]),
    status: _PostModelstatusValueEnumMap[reader.readByteOrNull(offsets[21])] ??
        PostStatus.pending,
    title: reader.readStringOrNull(offsets[22]),
    updatedAt: reader.readDateTimeOrNull(offsets[23]),
    viewCount: reader.readLongOrNull(offsets[24]),
  );
  return object;
}

P _postModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectList<AttachmentModel>(
        offset,
        AttachmentModelSchema.deserialize,
        allOffsets,
        AttachmentModel(),
      )) as P;
    case 1:
      return (reader.readObjectOrNull<UserModel>(
        offset,
        UserModelSchema.deserialize,
        allOffsets,
      )) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readLongOrNull(offset)) as P;
    case 4:
      return (reader.readObjectOrNull<CategoryEmbeddedModel>(
        offset,
        CategoryEmbeddedModelSchema.deserialize,
        allOffsets,
      )) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 7:
      return (reader.readLongOrNull(offset)) as P;
    case 8:
      return (reader.readBoolOrNull(offset)) as P;
    case 9:
      return (reader.readStringList(offset)) as P;
    case 10:
      return (reader.readBoolOrNull(offset)) as P;
    case 11:
      return (reader.readBoolOrNull(offset)) as P;
    case 12:
      return (reader.readLongOrNull(offset)) as P;
    case 13:
      return (reader.readObjectOrNull<PostLocationModel>(
        offset,
        PostLocationModelSchema.deserialize,
        allOffsets,
      )) as P;
    case 14:
      return (reader.readString(offset)) as P;
    case 15:
      return (reader.readStringList(offset)) as P;
    case 16:
      return (reader.readDoubleOrNull(offset)) as P;
    case 17:
      return (reader.readLongOrNull(offset)) as P;
    case 18:
      return (_PostModelreviewPermissionValueEnumMap[
              reader.readByteOrNull(offset)] ??
          ReviewPermissionEnum.everyone) as P;
    case 19:
      return (reader.readStringOrNull(offset)) as P;
    case 20:
      return (reader.readLongOrNull(offset)) as P;
    case 21:
      return (_PostModelstatusValueEnumMap[reader.readByteOrNull(offset)] ??
          PostStatus.pending) as P;
    case 22:
      return (reader.readStringOrNull(offset)) as P;
    case 23:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 24:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _PostModelreviewPermissionEnumValueMap = {
  'everyone': 0,
  'followers': 1,
  'noReviews': 2,
};
const _PostModelreviewPermissionValueEnumMap = {
  0: ReviewPermissionEnum.everyone,
  1: ReviewPermissionEnum.followers,
  2: ReviewPermissionEnum.noReviews,
};
const _PostModelstatusEnumValueMap = {
  'pending': 0,
  'approved': 1,
  'rejected': 2,
  'draft': 3,
};
const _PostModelstatusValueEnumMap = {
  0: PostStatus.pending,
  1: PostStatus.approved,
  2: PostStatus.rejected,
  3: PostStatus.draft,
};

Id _postModelGetId(PostModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _postModelGetLinks(PostModel object) {
  return [];
}

void _postModelAttach(IsarCollection<dynamic> col, Id id, PostModel object) {}

extension PostModelQueryWhereSort
    on QueryBuilder<PostModel, PostModel, QWhere> {
  QueryBuilder<PostModel, PostModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PostModelQueryWhere
    on QueryBuilder<PostModel, PostModel, QWhereClause> {
  QueryBuilder<PostModel, PostModel, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PostModelQueryFilter
    on QueryBuilder<PostModel, PostModel, QFilterCondition> {
  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'attachments',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'attachments',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      attachmentsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'attachments',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'author',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'author',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'authorBadge',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'authorBadge',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'authorBadge',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'authorBadge',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> authorBadgeMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'authorBadge',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'authorBadge',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'authorBadge',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'authorBadgePriority',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'authorBadgePriority',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityEqualTo(int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'authorBadgePriority',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'authorBadgePriority',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'authorBadgePriority',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      authorBadgePriorityBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'authorBadgePriority',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> categoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'category',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      categoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'category',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'content',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'content',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'content',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'content',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'content',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> contentIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'content',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      contentIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'content',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> createdAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      createdAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'createdAt',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> createdAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> createdAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> createdAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> distanceIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'distance',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      distanceIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'distance',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> distanceEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'distance',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> distanceGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'distance',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> distanceLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'distance',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> distanceBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'distance',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      enableLocationRealtimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'enableLocationRealtime',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      enableLocationRealtimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'enableLocationRealtime',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      enableLocationRealtimeEqualTo(bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'enableLocationRealtime',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> hashTagsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'hashTags',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'hashTags',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'hashTags',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'hashTags',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'hashTags',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'hashTags',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'hashTags',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> hashTagsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      hashTagsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'hashTags',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> idGreaterThan(
    Id value, {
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

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> idLessThan(
    Id value, {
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

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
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

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isLikedIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'isLiked',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isLikedIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'isLiked',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isLikedEqualTo(
      bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isLiked',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isSavedIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'isSaved',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isSavedIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'isSaved',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> isSavedEqualTo(
      bool? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isSaved',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> likeCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'likeCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      likeCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'likeCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> likeCountEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'likeCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      likeCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'likeCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> likeCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'likeCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> likeCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'likeCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> locationIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      locationIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'location',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'postId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'postId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'postId',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> postIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'postId',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'rejectReasons',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'rejectReasons',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rejectReasons',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'rejectReasons',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'rejectReasons',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rejectReasons',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'rejectReasons',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      rejectReasonsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'rejectReasons',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reviewAvgRating',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reviewAvgRating',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingEqualTo(
    double? value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewAvgRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reviewAvgRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reviewAvgRating',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewAvgRatingBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reviewAvgRating',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'reviewCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'reviewCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> reviewCountEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reviewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> reviewCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reviewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> reviewCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reviewCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewPermissionEqualTo(ReviewPermissionEnum value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reviewPermission',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewPermissionGreaterThan(
    ReviewPermissionEnum value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reviewPermission',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewPermissionLessThan(
    ReviewPermissionEnum value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reviewPermission',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      reviewPermissionBetween(
    ReviewPermissionEnum lower,
    ReviewPermissionEnum upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reviewPermission',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'searchText',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      searchTextIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'searchText',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      searchTextGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'searchText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      searchTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'searchText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> searchTextMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'searchText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      searchTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'searchText',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      searchTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'searchText',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> shareCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'shareCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      shareCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'shareCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> shareCountEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'shareCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      shareCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'shareCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> shareCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'shareCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> shareCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'shareCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> statusEqualTo(
      PostStatus value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> statusGreaterThan(
    PostStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> statusLessThan(
    PostStatus value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'status',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> statusBetween(
    PostStatus lower,
    PostStatus upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'status',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'title',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'title',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'title',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'title',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'title',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> titleIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'title',
        value: '',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> updatedAtIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      updatedAtIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'updatedAt',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> updatedAtEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      updatedAtGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> updatedAtLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> updatedAtBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> viewCountIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'viewCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      viewCountIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'viewCount',
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> viewCountEqualTo(
      int? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'viewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition>
      viewCountGreaterThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'viewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> viewCountLessThan(
    int? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'viewCount',
        value: value,
      ));
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> viewCountBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'viewCount',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PostModelQueryObject
    on QueryBuilder<PostModel, PostModel, QFilterCondition> {
  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> attachmentsElement(
      FilterQuery<AttachmentModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'attachments');
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> author(
      FilterQuery<UserModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'author');
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> category(
      FilterQuery<CategoryEmbeddedModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'category');
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterFilterCondition> location(
      FilterQuery<PostLocationModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'location');
    });
  }
}

extension PostModelQueryLinks
    on QueryBuilder<PostModel, PostModel, QFilterCondition> {}

extension PostModelQuerySortBy on QueryBuilder<PostModel, PostModel, QSortBy> {
  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByAuthorBadge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadge', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByAuthorBadgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadge', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByAuthorBadgePriority() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadgePriority', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      sortByAuthorBadgePriorityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadgePriority', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByContent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'content', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByContentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'content', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distance', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distance', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      sortByEnableLocationRealtime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableLocationRealtime', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      sortByEnableLocationRealtimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableLocationRealtime', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByIsLiked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isLiked', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByIsLikedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isLiked', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByIsSaved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSaved', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByIsSavedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSaved', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByLikeCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'likeCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByLikeCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'likeCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByReviewAvgRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewAvgRating', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByReviewAvgRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewAvgRating', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByReviewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByReviewCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByReviewPermission() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewPermission', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      sortByReviewPermissionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewPermission', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortBySearchText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'searchText', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortBySearchTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'searchText', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByShareCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shareCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByShareCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shareCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByViewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> sortByViewCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewCount', Sort.desc);
    });
  }
}

extension PostModelQuerySortThenBy
    on QueryBuilder<PostModel, PostModel, QSortThenBy> {
  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByAuthorBadge() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadge', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByAuthorBadgeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadge', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByAuthorBadgePriority() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadgePriority', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      thenByAuthorBadgePriorityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'authorBadgePriority', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByContent() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'content', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByContentDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'content', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distance', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByDistanceDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'distance', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      thenByEnableLocationRealtime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableLocationRealtime', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      thenByEnableLocationRealtimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'enableLocationRealtime', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByIsLiked() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isLiked', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByIsLikedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isLiked', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByIsSaved() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSaved', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByIsSavedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSaved', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByLikeCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'likeCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByLikeCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'likeCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByReviewAvgRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewAvgRating', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByReviewAvgRatingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewAvgRating', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByReviewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByReviewCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByReviewPermission() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewPermission', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy>
      thenByReviewPermissionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reviewPermission', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenBySearchText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'searchText', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenBySearchTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'searchText', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByShareCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shareCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByShareCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'shareCount', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByStatusDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'status', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByTitle() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByTitleDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'title', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByViewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewCount', Sort.asc);
    });
  }

  QueryBuilder<PostModel, PostModel, QAfterSortBy> thenByViewCountDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'viewCount', Sort.desc);
    });
  }
}

extension PostModelQueryWhereDistinct
    on QueryBuilder<PostModel, PostModel, QDistinct> {
  QueryBuilder<PostModel, PostModel, QDistinct> distinctByAuthorBadge(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'authorBadge', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct>
      distinctByAuthorBadgePriority() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'authorBadgePriority');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByContent(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'content', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByDistance() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'distance');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct>
      distinctByEnableLocationRealtime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'enableLocationRealtime');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByHashTags() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'hashTags');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByIsLiked() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isLiked');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByIsSaved() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSaved');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByLikeCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'likeCount');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByPostId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'postId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByRejectReasons() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rejectReasons');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByReviewAvgRating() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reviewAvgRating');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByReviewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reviewCount');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByReviewPermission() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reviewPermission');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctBySearchText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'searchText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByShareCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'shareCount');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByStatus() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'status');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByTitle(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'title', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<PostModel, PostModel, QDistinct> distinctByViewCount() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'viewCount');
    });
  }
}

extension PostModelQueryProperty
    on QueryBuilder<PostModel, PostModel, QQueryProperty> {
  QueryBuilder<PostModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PostModel, List<AttachmentModel>?, QQueryOperations>
      attachmentsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'attachments');
    });
  }

  QueryBuilder<PostModel, UserModel?, QQueryOperations> authorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'author');
    });
  }

  QueryBuilder<PostModel, String?, QQueryOperations> authorBadgeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'authorBadge');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations>
      authorBadgePriorityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'authorBadgePriority');
    });
  }

  QueryBuilder<PostModel, CategoryEmbeddedModel?, QQueryOperations>
      categoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'category');
    });
  }

  QueryBuilder<PostModel, String?, QQueryOperations> contentProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'content');
    });
  }

  QueryBuilder<PostModel, DateTime?, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations> distanceProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'distance');
    });
  }

  QueryBuilder<PostModel, bool?, QQueryOperations>
      enableLocationRealtimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'enableLocationRealtime');
    });
  }

  QueryBuilder<PostModel, List<String>?, QQueryOperations> hashTagsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'hashTags');
    });
  }

  QueryBuilder<PostModel, bool?, QQueryOperations> isLikedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isLiked');
    });
  }

  QueryBuilder<PostModel, bool?, QQueryOperations> isSavedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSaved');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations> likeCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'likeCount');
    });
  }

  QueryBuilder<PostModel, PostLocationModel?, QQueryOperations>
      locationProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'location');
    });
  }

  QueryBuilder<PostModel, String, QQueryOperations> postIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'postId');
    });
  }

  QueryBuilder<PostModel, List<String>?, QQueryOperations>
      rejectReasonsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rejectReasons');
    });
  }

  QueryBuilder<PostModel, double?, QQueryOperations> reviewAvgRatingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewAvgRating');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations> reviewCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewCount');
    });
  }

  QueryBuilder<PostModel, ReviewPermissionEnum, QQueryOperations>
      reviewPermissionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reviewPermission');
    });
  }

  QueryBuilder<PostModel, String?, QQueryOperations> searchTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'searchText');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations> shareCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'shareCount');
    });
  }

  QueryBuilder<PostModel, PostStatus, QQueryOperations> statusProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'status');
    });
  }

  QueryBuilder<PostModel, String?, QQueryOperations> titleProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'title');
    });
  }

  QueryBuilder<PostModel, DateTime?, QQueryOperations> updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<PostModel, int?, QQueryOperations> viewCountProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'viewCount');
    });
  }
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostModel _$PostModelFromJson(Map<String, dynamic> json) => PostModel(
      postId: json['_id'] as String,
      title: json['title'] as String?,
      content: json['content'] as String?,
      author: json['author'] == null
          ? null
          : UserModel.fromJson(json['author'] as Map<String, dynamic>),
      category: json['category'] == null
          ? null
          : CategoryEmbeddedModel.fromJson(
              json['category'] as Map<String, dynamic>),
      reviewCount: (json['reviewCount'] as num?)?.toInt(),
      reviewAvgRating: (json['reviewAvgRating'] as num?)?.toDouble(),
      likeCount: (json['likeCount'] as num?)?.toInt(),
      shareCount: (json['shareCount'] as num?)?.toInt(),
      viewCount: (json['viewCount'] as num?)?.toInt(),
      location: json['location'] == null
          ? null
          : PostLocationModel.fromJson(
              json['location'] as Map<String, dynamic>),
      status: json['status'] == null
          ? PostStatus.pending
          : postStatusFromJson(json['status'] as String),
      hashTags: (json['hashTags'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => AttachmentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      searchText: json['searchText'] as String?,
      authorBadge: json['authorBadge'] as String?,
      authorBadgePriority: (json['authorBadgePriority'] as num?)?.toInt(),
      distance: (json['distance'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      isLiked: json['isLiked'] as bool?,
      isSaved: json['isSaved'] as bool?,
      enableLocationRealtime: json['enableLocationRealtime'] as bool?,
      rejectReasons: (json['rejectReasons'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      reviewPermission: json['reviewPermission'] == null
          ? ReviewPermissionEnum.everyone
          : reviewPermissionFromJson(json['reviewPermission'] as String),
    );

Map<String, dynamic> _$PostModelToJson(PostModel instance) => <String, dynamic>{
      '_id': instance.postId,
      'title': instance.title,
      'content': instance.content,
      'author': instance.author,
      'category': instance.category,
      'reviewCount': instance.reviewCount,
      'reviewAvgRating': instance.reviewAvgRating,
      'likeCount': instance.likeCount,
      'shareCount': instance.shareCount,
      'viewCount': instance.viewCount,
      'location': instance.location,
      'hashTags': instance.hashTags,
      'attachments': instance.attachments,
      'searchText': instance.searchText,
      'authorBadge': instance.authorBadge,
      'authorBadgePriority': instance.authorBadgePriority,
      'distance': instance.distance,
      'isLiked': instance.isLiked,
      'isSaved': instance.isSaved,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'enableLocationRealtime': instance.enableLocationRealtime,
      'rejectReasons': instance.rejectReasons,
    };

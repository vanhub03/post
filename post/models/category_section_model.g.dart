// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_section_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCategorySectionModelCollection on Isar {
  IsarCollection<CategorySectionModel> get categorySectionModels =>
      this.collection();
}

const CategorySectionModelSchema = CollectionSchema(
  name: r'CategorySectionModel',
  id: -5645691472684272947,
  properties: {
    r'categories': PropertySchema(
      id: 0,
      name: r'categories',
      type: IsarType.objectList,
      target: r'CategoryModel',
    ),
    r'group': PropertySchema(
      id: 1,
      name: r'group',
      type: IsarType.object,
      target: r'GroupModel',
    ),
    r'sectionId': PropertySchema(
      id: 2,
      name: r'sectionId',
      type: IsarType.string,
    )
  },
  estimateSize: _categorySectionModelEstimateSize,
  serialize: _categorySectionModelSerialize,
  deserialize: _categorySectionModelDeserialize,
  deserializeProp: _categorySectionModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'CategoryModel': CategoryModelSchema,
    r'TranslationModel': TranslationModelSchema,
    r'GroupModel': GroupModelSchema
  },
  getId: _categorySectionModelGetId,
  getLinks: _categorySectionModelGetLinks,
  attach: _categorySectionModelAttach,
  version: '3.3.0-dev.3',
);

int _categorySectionModelEstimateSize(
  CategorySectionModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final list = object.categories;
    if (list != null) {
      bytesCount += 3 + list.length * 3;
      {
        final offsets = allOffsets[CategoryModel]!;
        for (var i = 0; i < list.length; i++) {
          final value = list[i];
          bytesCount +=
              CategoryModelSchema.estimateSize(value, offsets, allOffsets);
        }
      }
    }
  }
  {
    final value = object.group;
    if (value != null) {
      bytesCount += 3 +
          GroupModelSchema.estimateSize(
              value, allOffsets[GroupModel]!, allOffsets);
    }
  }
  {
    final value = object.sectionId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _categorySectionModelSerialize(
  CategorySectionModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObjectList<CategoryModel>(
    offsets[0],
    allOffsets,
    CategoryModelSchema.serialize,
    object.categories,
  );
  writer.writeObject<GroupModel>(
    offsets[1],
    allOffsets,
    GroupModelSchema.serialize,
    object.group,
  );
  writer.writeString(offsets[2], object.sectionId);
}

CategorySectionModel _categorySectionModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CategorySectionModel(
    categories: reader.readObjectList<CategoryModel>(
      offsets[0],
      CategoryModelSchema.deserialize,
      allOffsets,
      CategoryModel(),
    ),
    group: reader.readObjectOrNull<GroupModel>(
      offsets[1],
      GroupModelSchema.deserialize,
      allOffsets,
    ),
    sectionId: reader.readStringOrNull(offsets[2]),
  );
  return object;
}

P _categorySectionModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectList<CategoryModel>(
        offset,
        CategoryModelSchema.deserialize,
        allOffsets,
        CategoryModel(),
      )) as P;
    case 1:
      return (reader.readObjectOrNull<GroupModel>(
        offset,
        GroupModelSchema.deserialize,
        allOffsets,
      )) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _categorySectionModelGetId(CategorySectionModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _categorySectionModelGetLinks(
    CategorySectionModel object) {
  return [];
}

void _categorySectionModelAttach(
    IsarCollection<dynamic> col, Id id, CategorySectionModel object) {}

extension CategorySectionModelQueryWhereSort
    on QueryBuilder<CategorySectionModel, CategorySectionModel, QWhere> {
  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CategorySectionModelQueryWhere
    on QueryBuilder<CategorySectionModel, CategorySectionModel, QWhereClause> {
  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhereClause>
      idNotEqualTo(Id id) {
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

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterWhereClause>
      idBetween(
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

extension CategorySectionModelQueryFilter on QueryBuilder<CategorySectionModel,
    CategorySectionModel, QFilterCondition> {
  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'categories',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'categories',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'categories',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> groupIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'group',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> groupIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'group',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> idLessThan(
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

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> idBetween(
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

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'sectionId',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'sectionId',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sectionId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
          QAfterFilterCondition>
      sectionIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'sectionId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
          QAfterFilterCondition>
      sectionIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'sectionId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sectionId',
        value: '',
      ));
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> sectionIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'sectionId',
        value: '',
      ));
    });
  }
}

extension CategorySectionModelQueryObject on QueryBuilder<CategorySectionModel,
    CategorySectionModel, QFilterCondition> {
  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> categoriesElement(FilterQuery<CategoryModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'categories');
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel,
      QAfterFilterCondition> group(FilterQuery<GroupModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'group');
    });
  }
}

extension CategorySectionModelQueryLinks on QueryBuilder<CategorySectionModel,
    CategorySectionModel, QFilterCondition> {}

extension CategorySectionModelQuerySortBy
    on QueryBuilder<CategorySectionModel, CategorySectionModel, QSortBy> {
  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      sortBySectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectionId', Sort.asc);
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      sortBySectionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectionId', Sort.desc);
    });
  }
}

extension CategorySectionModelQuerySortThenBy
    on QueryBuilder<CategorySectionModel, CategorySectionModel, QSortThenBy> {
  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      thenBySectionId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectionId', Sort.asc);
    });
  }

  QueryBuilder<CategorySectionModel, CategorySectionModel, QAfterSortBy>
      thenBySectionIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectionId', Sort.desc);
    });
  }
}

extension CategorySectionModelQueryWhereDistinct
    on QueryBuilder<CategorySectionModel, CategorySectionModel, QDistinct> {
  QueryBuilder<CategorySectionModel, CategorySectionModel, QDistinct>
      distinctBySectionId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectionId', caseSensitive: caseSensitive);
    });
  }
}

extension CategorySectionModelQueryProperty on QueryBuilder<
    CategorySectionModel, CategorySectionModel, QQueryProperty> {
  QueryBuilder<CategorySectionModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<CategorySectionModel, List<CategoryModel>?, QQueryOperations>
      categoriesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'categories');
    });
  }

  QueryBuilder<CategorySectionModel, GroupModel?, QQueryOperations>
      groupProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'group');
    });
  }

  QueryBuilder<CategorySectionModel, String?, QQueryOperations>
      sectionIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectionId');
    });
  }
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategorySectionModel _$CategorySectionModelFromJson(
        Map<String, dynamic> json) =>
    CategorySectionModel(
      sectionId: json['_id'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      group: json['group'] == null
          ? null
          : GroupModel.fromJson(json['group'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CategorySectionModelToJson(
        CategorySectionModel instance) =>
    <String, dynamic>{
      '_id': instance.sectionId,
      'categories': instance.categories,
      'group': instance.group,
    };

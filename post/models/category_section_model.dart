import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';
part 'category_section_model.g.dart';

@Collection()
@JsonSerializable()
class CategorySectionModel {
  @JsonKey(includeFromJson: false)
  Id get id => (sectionId ?? '').fastHash();
  @JsonKey(name: '_id')
  String? sectionId;
  List<CategoryModel>? categories;
  GroupModel? group;

  CategorySectionModel({this.sectionId, this.categories, this.group});

  factory CategorySectionModel.fromJson(Map<String, dynamic> json) =>
      _$CategorySectionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategorySectionModelToJson(this);
}

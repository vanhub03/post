import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'category_embedded_model.g.dart';

@Embedded()
@JsonSerializable()
class CategoryEmbeddedModel {
  @JsonKey(name: '_id')
  String? id;
  String? name;

  CategoryEmbeddedModel({
    this.id,
    this.name,
  });

  factory CategoryEmbeddedModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryEmbeddedModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryEmbeddedModelToJson(this);
}

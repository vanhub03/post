import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'category_model.g.dart';

@embedded
@JsonSerializable()
class CategoryModel {
  @JsonKey(name: '_id')
  String? categoryId;
  List<TranslationModel>? translations;

  CategoryModel({
    this.categoryId,
    this.translations,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);

  String getTranslatedName(String? languageCode) {
    TranslationModel? trans = translations
        ?.firstWhereOrNull((element) => element.locale == languageCode);
    if (trans != null) {
      return trans.name ?? '';
    }
    if (translations != null && translations!.isNotEmpty) {
      return translations!.first.name ?? '';
    }
    return '';
  }
}

import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'group_model.g.dart';

@embedded
@JsonSerializable()
class GroupModel {
  @JsonKey(name: '_id')
  String? groupId;
  List<TranslationModel>? translations;

  GroupModel({
    this.groupId,
    this.translations,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) =>
      _$GroupModelFromJson(json);

  Map<String, dynamic> toJson() => _$GroupModelToJson(this);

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

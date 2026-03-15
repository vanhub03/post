import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'translation_model.g.dart';

@embedded
@JsonSerializable()
class TranslationModel {
  String? name;
  String? locale;

  TranslationModel({this.name, this.locale});

  factory TranslationModel.fromJson(Map<String, dynamic> json) =>
      _$TranslationModelFromJson(json);

  Map<String, dynamic> toJson() => _$TranslationModelToJson(this);
}

import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'address_embedded_model.g.dart';

@Embedded()
@JsonSerializable()
class AddressEmbeddedModel {
  String? formatted;
  String? street;
  String? city;
  String? state;
  String? country;
  String? postalCode;

  AddressEmbeddedModel({
    this.city,
    this.country,
    this.formatted,
    this.postalCode,
    this.state,
    this.street,
  });

  factory AddressEmbeddedModel.fromJson(Map<String, dynamic> json) =>
      _$AddressEmbeddedModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddressEmbeddedModelToJson(this);
}

import 'package:neme/app/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_location_model.g.dart';

@Embedded()
@JsonSerializable()
class PostLocationModel {
  String? name;
  double? lat;
  double? lng;
  AddressEmbeddedModel? address;

  PostLocationModel({
    this.address,
    this.lat,
    this.lng,
    this.name,
  });

  factory PostLocationModel.fromJson(Map<String, dynamic> json) =>
      _$PostLocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostLocationModelToJson(this);

  PlaceModel toPlaceModel() {
    AddressModel placeAddress = AddressModel(
      formatted: address?.formatted,
      city: address?.city,
      country: address?.country,
      state: address?.state,
      postalCode: address?.postalCode,
      street: address?.street,
    );
    return PlaceModel(
      placeId: const Uuid().v4(),
      name: name,
      lat: lat,
      lng: lng,
      address: placeAddress,
    );
  }
}

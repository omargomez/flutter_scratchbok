import 'package:json_annotation/json_annotation.dart';

part 'country_info.g.dart';

@JsonSerializable()
class CountryName {
  final String? common;
  final String? official;
  
  CountryName(this.common, this.official);
  
  // Reference generated code
  factory CountryName.fromJson(Map<String, dynamic> json) => _$CountryNameFromJson(json);
  Map<String, dynamic> toJson() => _$CountryNameToJson(this);  
}

@JsonSerializable()
class CountryInfo {
  final CountryName? name;
  final String? cca2;

  CountryInfo(this.name, this.cca2);

  // Reference generated code
  factory CountryInfo.fromJson(Map<String, dynamic> json) => _$CountryInfoFromJson(json);
  Map<String, dynamic> toJson() => _$CountryInfoToJson(this);  
}

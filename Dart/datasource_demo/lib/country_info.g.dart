// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CountryName _$CountryNameFromJson(Map<String, dynamic> json) =>
    CountryName(json['common'] as String?, json['official'] as String?);

Map<String, dynamic> _$CountryNameToJson(CountryName instance) =>
    <String, dynamic>{'common': instance.common, 'official': instance.official};

CountryInfo _$CountryInfoFromJson(Map<String, dynamic> json) => CountryInfo(
  json['name'] == null
      ? null
      : CountryName.fromJson(json['name'] as Map<String, dynamic>),
  json['cca2'] as String?,
);

Map<String, dynamic> _$CountryInfoToJson(CountryInfo instance) =>
    <String, dynamic>{'name': instance.name, 'cca2': instance.cca2};

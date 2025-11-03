// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

part of 'datasource_demo.dart';

// **************************************************************************
// ChopperGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
final class _$CountriesService extends CountriesService {
  _$CountriesService([ChopperClient? client]) {
    if (client == null) return;
    this.client = client;
  }

  @override
  final Type definitionType = CountriesService;

  @override
  Future<Response<List<CountryInfo>>> getAll(String fields) {
    final Uri $url = Uri.parse('/v3.1/all');
    final Map<String, dynamic> $params = <String, dynamic>{'fields': fields};
    final Request $request = Request(
      'GET',
      $url,
      client.baseUrl,
      parameters: $params,
    );
    return client.send<List<CountryInfo>, CountryInfo>($request);
  }
}

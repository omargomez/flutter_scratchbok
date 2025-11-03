import "dart:async";
import 'package:datasource_demo/datasource_demo.dart' as datasource_demo;
import 'package:chopper/chopper.dart';
import 'package:datasource_demo/country_info.dart';
import 'package:datasource_demo/json_converter.dart';

part 'datasource_demo.chopper.dart';
// https://restcountries.com/v3.1/all?fields=name,cca2

@ChopperApi(baseUrl: "/v3.1")
abstract class CountriesService extends ChopperService {

  static CountriesService create([ChopperClient? client]) => 
    _$CountriesService(client);

  @GET(path: "/all")
  Future<Response<List<CountryInfo>>> getAll(@Query() String fields);

}

void main(List<String> arguments) async {
  // This is important !!!!
  final converter = const JsonSerializableConverter({
    CountryInfo: CountryInfo.fromJson,
  });
  
  final chopper = ChopperClient(
      baseUrl: Uri.parse("https://restcountries.com"),
      services: [
        // Create and pass an instance of the generated service to the client
        CountriesService.create()
      ],
      converter: converter,
    );
    
    final service = CountriesService.create(chopper);

    final response = await service.getAll("name,cca2");

  if (response.isSuccessful) {
    final body = response.body ?? [];
    for (final item in body) {
        print("### name: ${item.name?.common}, code: ${item.cca2}");
    }
  
    // print("### body: $body");
  } else {
    final code = response.statusCode;
    final error = response.error;
    print("### error: $error");
  }

}

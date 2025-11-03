// ignore_for_file: strict_raw_type, inference_failure_on_function_invocation

import 'dart:async';

import 'package:chopper/chopper.dart';

typedef JsonFactory<T> = T Function(Map<String, dynamic> json);
typedef JsonFactoryWithStatus<T> = T Function(Map<String, dynamic> json, int statusCode);

class JsonSerializableConverter extends JsonConverter {
  const JsonSerializableConverter(this.factories, {this.errorFactory});
  final Map<Type, JsonFactory> factories;
  final JsonFactoryWithStatus? errorFactory;

  ResultType? _decodeMap<ResultType>(Map<String, dynamic> values) {
    /// Get jsonFactory using Type parameters
    /// if not found or invalid, throw error or return null
    final fromJson = factories[ResultType];
    if (fromJson == null || fromJson is! JsonFactory<ResultType>) {
      /// throw serializer not found error;
      return null;
    }

    return fromJson(values);
  }

  List<Item> _decodeList<ResultType, Item>(Iterable values) =>
      values.where((v) => v != null).map<Item>((v) => _decode<Item, Item>(v) as Item).toList();

  dynamic _decode<ResultType, Item>(dynamic entity) {
    if (entity is Map) {
      return _decodeMap<ResultType>(entity as Map<String, dynamic>);
    }
    if (entity is Iterable) {
      return _decodeList<ResultType, Item>(entity as List);
    }

    return entity;
  }

  @override
  FutureOr<Response<ResultType>> convertResponse<ResultType, Item>(
    Response response,
  ) async {
    // use [JsonConverter] to decode json
    final jsonRes = await super.convertResponse(response);
    final decodedBody = _decode<ResultType, Item>(jsonRes.body);
    return jsonRes.copyWith<ResultType>(body: decodedBody as ResultType);
  }

  @override
  FutureOr<Response> convertError<ResultType, Item>(Response response) async {
    // use [JsonConverter] to decode json
    final jsonRes = await super.convertError(response);
    if (errorFactory == null) return jsonRes;

    final result = errorFactory!(jsonRes.body as Map<String, dynamic>, response.statusCode);
    if (result == null) return jsonRes;

    return jsonRes.copyWith(body: result);
  }
}

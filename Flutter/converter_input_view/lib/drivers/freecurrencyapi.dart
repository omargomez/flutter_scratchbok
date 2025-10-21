import 'package:converter_input_view/models/currencyservice.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class FreeCurrencyItem {
  final String? symbol;
  final String? name;
  final String? symbolNative;
  final String? code;
  final String? namePlural;
  final String? type;
  final int? decimalDigits;
  final int? rounding;
  
  FreeCurrencyItem(this.symbol,this.name, this.symbolNative, this.code, this.namePlural, this.type, this.decimalDigits, this.rounding);

  factory FreeCurrencyItem.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'symbol': String? symbol, 
        'name': String? name, 
        'symbol_native': String? symbolNative,
        'code': String? code,
        'name_plural': String? namePlural,
        'type': String? type,
        'decimal_digits': int? decimalDigits,
        'rounding': int? rounding,
        } => FreeCurrencyItem(symbol, name, symbolNative, code, namePlural, type, decimalDigits, rounding),
      _ => throw const FormatException('Failed to load currency.'),
    };
  }

}

class FreeCurrencyAPIService implements CurrencyService {

  final _key = "fca_live_HFUGR7uEv2mHKuT4QqwmCgVkimym1Nr2TFoyvhxO";
  
  Future<List<FreeCurrencyItem>> _currencies() async {
    final endpoint = Uri.parse("https://api.freecurrencyapi.com/v1/currencies?apikey=$_key&currencies=");
    final response = await http.get(endpoint);    
    
    Map<String, dynamic> currencyMap = json.decode(response.body);
  
    List<FreeCurrencyItem> result = [];

    if (currencyMap["data"] case Map<String, dynamic> dataMap) {
      for (final item in dataMap.entries) {
        if (item.value case Map<String, dynamic> itemMap) {
          result.add(FreeCurrencyItem.fromJson(itemMap));
        }
      }
      return result;
    }

    return result;
  }
  
  Future<num> _latest(String sourceSymbol, String targetSymbol) async {
    final endpoint = Uri.parse("https://api.freecurrencyapi.com/v1/latest?apikey=$_key&base_currency=$sourceSymbol&currencies=$targetSymbol");
    final response = await http.get(endpoint);    
    Map<String, dynamic> resultMap = json.decode(response.body);
    
    if (resultMap["data"] case Map<String, dynamic> dataMap) {
      return dataMap.entries.first.value as num;
    }
    return 0;
  }
  
  // TODO: Extension??
  @override
  Future<List<Currency>> allCurrencies() async {
    final rawCurrencies = await _currencies();
    // TODO, if let? 
    final result = rawCurrencies.map((i) => Currency(i.name ?? "??", i.code ?? "??")).toList();
    return result;
  }
  
  @override
  Future<num> getRate(String sourceSymbol, String targetSymbol) async {
    final result = await _latest(sourceSymbol, targetSymbol);
    return result;
  }

}

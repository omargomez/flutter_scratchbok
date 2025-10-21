import 'package:networking/networking.dart' as networking;
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:developer';

void simpleSample() async {
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/albums/1'));    
  print('Body: ${response.body}!');
}

final allCurrenciesUri = Uri.parse("https://api.freecurrencyapi.com/v1/currencies?apikey=fca_live_HFUGR7uEv2mHKuT4QqwmCgVkimym1Nr2TFoyvhxO&currencies=");

void rawCurrencies() async {
  final response = await http.get(allCurrenciesUri);    
  print('Body: ${response.body}!');
}

final currencyJSON = """
{
      "symbol": "€",
      "name": "Euro",
      "symbol_native": "€",
      "code": "EUR",
      "name_plural": "Euros",
      "type": "fiat",
      "decimal_digits": 2,
      "rounding": 0
}
""";

void jsonDecoding() {
  try {
    Map<String, dynamic> currencyMap = json.decode(currencyJSON);
    for (final item in currencyMap.entries) {
      print("Currency entry: ${item.key}, ${item.value}");
    }
    
    final currencyObject = Currency.fromJson(currencyMap);
    // inspect(currencyObject);
    print("Currency Symbol: ${currencyObject.symbol}");

  } catch (e) {
    print("Error: $e");
  }
}

class Currency {
  final String symbol;
  final String name;
  final String symbolNative;
  final String code;
  final String namePlural;
  final String type;
  final int decimalDigits;
  final int rounding;

  Currency(this.symbol,this.name, this.symbolNative, this.code, this.namePlural, this.type, this.decimalDigits, this.rounding);
  
  factory Currency.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {'symbol': String? symbol, 
        'name': String? name, 
        'symbol_native': String? symbolNative,
        'code': String? code,
        'name_plural': String? namePlural,
        'type': String? type,
        'decimal_digits': int? decimalDigits,
        'rounding': int? rounding,
        } => Currency(symbol ?? "", name ?? "", symbolNative ?? "", code ?? "", namePlural ?? "", type ?? "", decimalDigits ?? 0, rounding ?? 0),
      _ => throw const FormatException('Failed to load currency.'),
    };
  }
}

Future<Currency?> firstCurrency() async {
  final response = await http.get(allCurrenciesUri);    
  Map<String, dynamic> currencyMap = json.decode(response.body);
  
  if (currencyMap.containsKey("data")) {
    final data = currencyMap["data"] as Map<String, dynamic>;
    final first = data.keys.first;
    final firstMap = data[first] as Map<String, dynamic>;
    final firstCurrency = Currency.fromJson(firstMap);
    return firstCurrency;
  }

  return null;
}

Future<List<Currency>> allCurrenciesList() async {
  final response = await http.get(allCurrenciesUri);    
  Map<String, dynamic> currencyMap = json.decode(response.body);
  
  List<Currency> result = [];
  
  if (currencyMap["data"] case Map<String, dynamic> dataMap ) {
      for (final item in dataMap.entries) {
        if (item.value case Map<String, dynamic> itemMap) {
          result.add(Currency.fromJson(itemMap));
        }
      }
      return result;
  }

  return [];
}

void main(List<String> arguments) async {
  try {
    if (await firstCurrency() case var currency?) {
      print("First: ${currency.name}");
    }
    
    for (final curr in await allCurrenciesList()) {
      print("Currency: ${curr.name}");
    }
  } catch (e) {
    print("Error $e");
  }
}

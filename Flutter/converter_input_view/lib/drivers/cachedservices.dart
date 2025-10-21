

import 'package:converter_input_view/models/currencyservice.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DecoratedCachedCurrencyService extends CurrencyService {

  final CurrencyService _decoratedService;
  final Map<String, num> _cachedrate = {};

  DecoratedCachedCurrencyService(this._decoratedService); 
  
  @override
  Future<List<Currency>> allCurrencies() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    
    final savedCurrencies = preferences.getStringList("all_currencies");
    if (savedCurrencies != null) {
      return savedCurrencies.map((i) {
        final map = jsonDecode(i);
        return Currency.fromJson(map);
      }).toList();
    }

    final result = await _decoratedService.allCurrencies();
    final list = result.map((i) => jsonEncode(i.toJson())).toList();
    await preferences.setStringList("all_currencies", list);
    
    return result;
  }  
  
  @override
  Future<num> getRate(String sourceSymbol, String targetSymbol) async {
    final key = "$sourceSymbol:$targetSymbol";
    if (_cachedrate.containsKey(key)) {
      return _cachedrate[key] ?? 0;
    }
    final result = await _decoratedService.getRate(sourceSymbol, targetSymbol);
    _cachedrate[key] = result;
    return result;
  }

}
import 'package:converter_input_view/models/currencyservice.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class ConverterModel extends ChangeNotifier {

  static const defaultSourceCurrency = Currency("Euro", "EUR");
  static const defaultTargetCurrency = Currency("US Dollar", "USD");

  Currency _sourceCurrency;
  Currency _targetCurrency;
  List<Currency> _allCurrencies;
  num? _convertedCurrency;
  NumberFormat format;

  final CurrencyService _currencyService;

  ConverterModel(this._currencyService) : _sourceCurrency = ConverterModel.defaultSourceCurrency, 
    _targetCurrency = ConverterModel.defaultTargetCurrency, 
    _allCurrencies = [],
    _convertedCurrency = null,
    format = NumberFormat('#,##0.00');

  String get sourceSymbol => _sourceCurrency.code;
  String get sourceName => _sourceCurrency.name;
  set source(Currency value) {
    _sourceCurrency = value;
    notifyListeners();
  }
  String get targetSymbol => _targetCurrency.code;
  String get targetName => _targetCurrency.name;
  set target(Currency value) {
    _targetCurrency = value;
    notifyListeners();
  }
  List<Currency> get allCurrencies => _allCurrencies;
  num get covertedCurrency => _convertedCurrency ?? 0; // TODO rename
  String get displayCovertedCurrency => format.format(covertedCurrency);

  void init() async {
    // load currencies
    _allCurrencies = await _currencyService.allCurrencies();
  }
  
  void doConversion(num source) async {
    final rate = await _currencyService.getRate(_sourceCurrency.code, _targetCurrency.code);
    _convertedCurrency = source * rate;
    notifyListeners();
  }
  
  void swap() async {
    final temp = _sourceCurrency;
    _sourceCurrency = _targetCurrency;
    _targetCurrency = temp;
    notifyListeners();
  }
  
  Currency currencyFromSymbol(String symbol) {
    return _allCurrencies.firstWhere((i) => i.code == symbol);
  }
}
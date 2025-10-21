class Currency {

  final String name;
  final String code;
  
  const Currency(this.name, this.code);
  
  factory Currency.fromJson(Map<String, dynamic> map) {
    return Currency(map["name"] ?? "", map["code"] ?? "");
  }
  
  // This can be a get??
  Map<String, dynamic> toJson() {
    return {
      "name" : name,
      "code" : code
    };
  }

}

abstract class CurrencyService {

  // TODO: unimplemented exception 
  Future<List<Currency>> allCurrencies() async {
    return [];
  }

  Future<num> getRate(String sourceSymbol, String targetSymbol) async {
    return 0;
  }

}
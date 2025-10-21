import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

class InputModel extends ChangeNotifier {
  num amount;
  NumberFormat format;
  bool decimalMode;
  int decimalExp;

  InputModel(): amount = 0, format = NumberFormat('#,##0.00'), decimalMode = false, decimalExp = 10;
  
  void onDigitEvent(int digit) {
    if (!decimalMode) {
      amount = amount * 10 + digit;
    } else {
      if (decimalExp <= 100) {
        amount = amount + digit / (decimalExp as num);
        decimalExp = decimalExp * 10;        
      }
    }
    notifyListeners();
  }
  
  void onBack() {
  if (!decimalMode) {
    if (amount > 9) {
      amount = amount ~/ 10;
    } else {
      amount = 0;
    }
  } else {
      if (decimalExp == 10) {
        decimalMode = false;
        onBack();
        return;
      } else {
        // TODO
      }
  }
    notifyListeners();
  }
  
  void clear() {
    amount = 0;
    decimalMode = false;
    decimalExp = 10;
    notifyListeners();
  }
  
  void setDecimalMode() {
    decimalMode = true;
    decimalExp = 10;
  }
  
  String get displayAmount {
    return format.format(amount);
  }
  
  void notify() {
    notifyListeners();
  }
}

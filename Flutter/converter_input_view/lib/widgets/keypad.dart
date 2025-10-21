import 'package:converter_input_view/models/convertermodel.dart';
import 'package:converter_input_view/models/currencyservice.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum KeyTypeEnum {
  sourceCurrencySelection,
  targetCurrencySelection,
  conversionDirection, 
  digit,
  clear,
  back,
  operator,
  decimal,
  result,
}

enum OperatorTypeEnum {
  plus,
  minus,
  mul,
  div,
}

// TODO: Use any object?
class KeyInfo {
  final KeyTypeEnum keyType;
  final int? intValue;
  final String? stringValue;
  final OperatorTypeEnum? operatorValue;
  
  KeyInfo(this.keyType, this.intValue, this.stringValue, this.operatorValue);
  
  KeyInfo.sourceCurrencySelection(String value) : this(KeyTypeEnum.sourceCurrencySelection, null, value, null);
  KeyInfo.targetCurrencySelection(String value) : this(KeyTypeEnum.targetCurrencySelection, null, value, null);
  KeyInfo.conversionDirection() : this(KeyTypeEnum.conversionDirection, null, null, null);
  KeyInfo.digit(int value) : this(KeyTypeEnum.digit, value, null, null);
  KeyInfo.clear() : this(KeyTypeEnum.clear, null, null, null);
  KeyInfo.back() : this(KeyTypeEnum.back, null, null, null);
  KeyInfo.decimal() : this(KeyTypeEnum.decimal, null, null, null);
  KeyInfo.result() : this(KeyTypeEnum.result, null, null, null);
  KeyInfo.operator(OperatorTypeEnum value) : this(KeyTypeEnum.operator, null, null, value);
  
  String get title {
    return switch (keyType) {
      KeyTypeEnum.sourceCurrencySelection => stringValue ?? "??",
      KeyTypeEnum.targetCurrencySelection => stringValue ?? "??",
      KeyTypeEnum.conversionDirection => "→",
      KeyTypeEnum.digit => "$intValue",
      KeyTypeEnum.clear => "AC",
      KeyTypeEnum.back => "←",
      KeyTypeEnum.operator =>
        switch (operatorValue) {
          OperatorTypeEnum.plus => "+",
          OperatorTypeEnum.minus => "−",
          OperatorTypeEnum.mul => "×",
          OperatorTypeEnum.div => "÷",
          _ => "??"
        },
      KeyTypeEnum.decimal => ".",
      KeyTypeEnum.result => "=",
    };
  }
}

typedef KeyCallback = void Function(KeyInfo info);

class KeypadWidget extends StatelessWidget {

  final KeyCallback keyCallback;
  final _sourceMenu = GlobalKey<PopupMenuButtonState<(Currency, bool)>>();
  final _targetMenu = GlobalKey<PopupMenuButtonState<(Currency, bool)>>();

  // TODO: Why the freaking const restriction
  KeypadWidget(this.keyCallback, {super.key});

  @override
  Widget build(BuildContext context) {
    // void callback(KeyInfo info) => print("build: ${info.keyType}");
   return Container( 
      color: Colors.white,
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buttonRow1(context, keyCallback), 
        _buttonRow2(context, keyCallback), 
        _buttonRow3(context, keyCallback), 
        _buttonRow4(context, keyCallback), 
        _buttonRow5(context, keyCallback)
        ],));
  }

  Widget _buttonRow1(BuildContext context, KeyCallback callback) {
    return Padding(
      padding: EdgeInsets.only(left: 4, right: 4),
      child: Consumer<ConverterModel>(
        builder:
            (context, model, child) => Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                _popupButton( context, 2, 0, KeyInfo.sourceCurrencySelection(model.sourceSymbol), callback, _sourceMenu, model, true),
                _button(context, 1, 4, KeyInfo.conversionDirection(), callback), 
                _popupButton( context, 2, 4, KeyInfo.targetCurrencySelection(model.targetSymbol), callback, _targetMenu, model, false),
              ],
            ),
      ),
    );
  }
  
  Widget _buttonRow2(BuildContext context, KeyCallback callback) {
    return Padding(padding: EdgeInsets.only(left: 4, right: 4),
      child: Row(
    mainAxisSize: MainAxisSize.max,
      children: [_button(context, 1, 0, KeyInfo.digit(7), callback),
        _button(context, 1, 4, KeyInfo.digit(8), callback), 
        _button(context, 1, 4, KeyInfo.digit(9), callback), 
        _button(context, 1, 4, KeyInfo.clear(), callback), _button(context, 1, 4, KeyInfo.back(), callback),
        ],));
  }
  
  Widget _buttonRow3(BuildContext context, KeyCallback callback) {
    return Padding(padding: EdgeInsets.only(left: 4, right: 4),
      child: Row(
    mainAxisSize: MainAxisSize.max,
      children: [_button(context, 1, 0, KeyInfo.digit(4), callback), 
        _button(context, 1, 4, KeyInfo.digit(5), callback), 
        _button(context, 1, 4, KeyInfo.digit(6), callback), 
        _button(context, 1, 4, KeyInfo.operator(OperatorTypeEnum.div), callback), 
        _button(context, 1, 4, KeyInfo.operator(OperatorTypeEnum.mul), callback)],
    ));
  }

  Widget _buttonRow4(BuildContext context, KeyCallback callback) {
    return Padding(padding: EdgeInsets.only(left: 4, right: 4),
      child: Row(
    mainAxisSize: MainAxisSize.max,
      children: [_button(context, 1, 0, KeyInfo.digit(1), callback), 
        _button(context, 1, 4, KeyInfo.digit(2), callback), 
        _button(context, 1, 4, KeyInfo.digit(3), callback), 
        _button(context, 1, 4, KeyInfo.operator(OperatorTypeEnum.minus), callback), 
        _button(context, 1, 4, KeyInfo.operator(OperatorTypeEnum.plus), callback)],
    ),
    );
  }

  Widget _buttonRow5(BuildContext context, KeyCallback callback) {
    return Padding(padding: EdgeInsets.only(left: 4, right: 4),
      child: Row(
    mainAxisSize: MainAxisSize.max,
      children: [_button(context, 2, 0, KeyInfo.digit(0), callback), 
        _button(context, 1, 4, KeyInfo.decimal(), callback), 
        _button(context, 2, 4, KeyInfo.result(), callback)
        ],),
    );
  }

  PopupMenuItem<(Currency, bool)> _currencyToItem(Currency currency, bool isSource) {
    return PopupMenuItem<(Currency, bool)>(value: (currency, isSource), child: Text(currency.name));
  }

  Widget _popupButton(BuildContext context, int flex, double leftPadding, KeyInfo info, KeyCallback callback, GlobalKey<PopupMenuButtonState> targetKey, ConverterModel model, bool isSource) {
    buttonMapper(item) => _currencyToItem(item, isSource);
    void onSelection(Currency value, bool isTarget) {
      if (isSource) {
        callback(KeyInfo.sourceCurrencySelection(value.code));
      } else {
        callback(KeyInfo.targetCurrencySelection(value.code));
      }
    }

    return Expanded(
      flex: flex,
      child: Padding(
        padding: EdgeInsets.only(left: leftPadding),
        child: PopupMenuButton<(Currency, bool)>(
          onSelected: (value) => onSelection(value.$1, value.$2),
          key: targetKey,
          itemBuilder:
              (context) => model.allCurrencies.map(buttonMapper).toList(),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
            onPressed: () {
              targetKey.currentState?.showButtonMenu();
            },
            child: Text(info.stringValue ?? "??"),
          ),
        ),
      ),
    );
  }

  Widget _button(BuildContext context, int flex, double leftPadding, KeyInfo info, KeyCallback callback) {
    return Expanded(
      flex: flex,
      child: Padding(padding: EdgeInsets.only(left: leftPadding),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4.0),
            ),
          ),
          onPressed: () {
            callback(info);
          },
          child: Text(info.title),
        ),));
    
  }

}
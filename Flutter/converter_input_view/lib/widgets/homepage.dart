import 'package:converter_input_view/models/convertermodel.dart';
import 'package:converter_input_view/models/inputmodel.dart';
import 'package:converter_input_view/widgets/keypad.dart';
import 'package:converter_input_view/widgets/result.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {

  // TODO: Why const
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
  // Study callback syntax better
    return Consumer2<InputModel, ConverterModel>(builder:(context, value, converterModel, child) => _build(context, value, converterModel, child),);
  }
  
  Widget _build(BuildContext context, InputModel model, ConverterModel converterModel, Widget? child) {
    return Column(
    mainAxisAlignment: MainAxisAlignment.end,
      children: [Spacer(),
        ResultWidget(), 
        Spacer(),
        KeypadWidget((KeyInfo info) => _keyCallback(info, model, converterModel))],
    );
  }
  
  void _keyCallback(KeyInfo info, InputModel model, ConverterModel converterModel) {
      print("_keyCallback: ${info.keyType}}");      
      if (info.keyType == KeyTypeEnum.digit) {
        final digit = info.intValue ?? -1;
        model.onDigitEvent(digit);
      } else if (info.keyType == KeyTypeEnum.back) {
        model.onBack();
      } else if (info.keyType == KeyTypeEnum.conversionDirection) {
        converterModel.swap();
        model.notify();
      } else if (info.keyType == KeyTypeEnum.sourceCurrencySelection) {
        final curr = converterModel.currencyFromSymbol(info.stringValue ?? "");
        converterModel.source = curr;
        model.notify();
      } else if (info.keyType == KeyTypeEnum.targetCurrencySelection) {
        final curr = converterModel.currencyFromSymbol(info.stringValue ?? "");
        converterModel.target = curr;
        model.notify();
      } else if (info.keyType == KeyTypeEnum.clear) {
        model.clear();
      } else if (info.keyType == KeyTypeEnum.decimal) {
        model.setDecimalMode();
      } 

  }

}
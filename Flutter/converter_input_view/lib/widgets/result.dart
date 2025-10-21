import 'package:converter_input_view/models/convertermodel.dart';
import 'package:converter_input_view/models/inputmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResultWidget extends StatelessWidget {

  const ResultWidget({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      _input(context),
      _output(context),
    ],);
  }

  Widget _input(BuildContext context) {
    return Consumer2<InputModel, ConverterModel>(builder: (context, value, converter,child) => 
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text("${value.displayAmount} ${converter.sourceName} =",
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
      ) 
    );
  }

  Widget _output(BuildContext context) {
    return Consumer<ConverterModel>(builder: (context, value, child) => 
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text("${value.displayCovertedCurrency} ${value.targetName}",
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
      ) 
    );
  }

}
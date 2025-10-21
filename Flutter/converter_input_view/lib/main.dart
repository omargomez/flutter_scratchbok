
import 'package:converter_input_view/drivers/cachedservices.dart';
import 'package:converter_input_view/models/convertermodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'widgets/homepage.dart';
import 'models/inputmodel.dart';
import 'drivers/freecurrencyapi.dart';

void main() {
  runApp(const MainApp());
}



class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final inputModel = InputModel();
    final converterModel = ConverterModel(DecoratedCachedCurrencyService(FreeCurrencyAPIService()));
    inputModel.addListener(() => converterModel.doConversion(inputModel.amount));
    converterModel.init();
    return MaterialApp(
      home: Scaffold(
        body: MultiProvider(providers: [
          ChangeNotifierProvider<InputModel>(create: (context) => inputModel),
          ChangeNotifierProvider<ConverterModel>(create: (context) => converterModel),
        ],
        child: HomePage(),),
      ),
    );
  }
}

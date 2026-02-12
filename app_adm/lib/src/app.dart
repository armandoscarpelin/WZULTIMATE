import 'package:app_adm/src/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class App extends StatelessWidget {
  final AppController controller;

  const App({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BvxFutureBuilder(
        future: controller.verificaCache(),
        onComplete: (context, tela) {
          return tela;
        },
      ),
    );
  }
}

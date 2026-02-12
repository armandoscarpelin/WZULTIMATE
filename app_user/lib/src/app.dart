import 'package:wizmoney/src/app_controller.dart';
import 'package:core_module/core_module.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class App extends StatefulWidget {
  final AppController controller;
  const App({super.key, required this.controller});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    PreferenciaTema.setTema();
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    PreferenciaTema.setTema();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: PreferenciaTema.tema,
      builder: (BuildContext context, Brightness tema, _) {
        return MaterialApp(
          title: 'WizMoney',
          debugShowCheckedModeBanner: false,
          theme: tema == Brightness.dark
              ? ThemeApp.themeDark
              : ThemeApp.themeLight,
          // theme: ThemeApp.themeLight,
          home: BvxFutureBuilder(
            future: widget.controller.verificaCache(),
            onComplete: (context, tela) {
              return tela;
            },
          ),
        );
      },
    );
  }
}

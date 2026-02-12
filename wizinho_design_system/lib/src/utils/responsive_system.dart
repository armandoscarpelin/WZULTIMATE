import 'package:flutter/material.dart';

class ResponsiveSystem {
  final BuildContext context;

  const ResponsiveSystem({required this.context});

  double get larguraDaTela => MediaQuery.of(context).size.width;

  bool get isSmall => larguraDaTela < 700;

  int get colunas {
    if (isSmall) {
      int c = (larguraDaTela / 180).floor();
      if (c <= 2) {
        return 2;
      } else {
        return (larguraDaTela / 180).floor();
      }
    } else {
      double larguraProdutos = larguraDaTela - (larguraDaTela * 0.4);
      return (larguraProdutos / 180).floor();
    }
  }
}
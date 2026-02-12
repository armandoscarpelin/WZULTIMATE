import 'package:flutter/services.dart';

class MonetaryMask extends TextInputFormatter {
  final String monetarySymbol;
  final String cents;
  final String point;
  final int maxValue;

  MonetaryMask({
    this.monetarySymbol = "WZ ",
    this.cents = ",",
    this.point = ".",
    this.maxValue = 27,
  });

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    var novoValor = newValue.text
        .replaceAll(RegExp(r'\D'), '')
        .replaceAll(RegExp(r'^0+'), '');

    if (novoValor.isEmpty) {
      return newValue.copyWith(
          text: "$monetarySymbol 0${cents}00",
          selection: const TextSelection.collapsed(offset: 6));
    }

    if (novoValor.length > maxValue) {
      return oldValue;
    }

    var listValor = novoValor.split('').reversed.toList();
    String result = '';

    if (novoValor.length == 1) {
      result = "0${cents}0$novoValor";
    } else if (novoValor.length == 2) {
      result = "0$cents$novoValor";
    } else {
      for (var i = 0; i < listValor.length; i++) {
        if (i == 2) {
          result += cents;
        } else if (i > 2 && (i - 2) % 3 == 0) {
          result += point;
        }
        result += listValor[i];
      }
      result = result.split('').reversed.join('');
    }

    String valorFormatado = "$monetarySymbol$result";

    return newValue.copyWith(
      text: valorFormatado,
      selection: TextSelection.collapsed(offset: valorFormatado.length),
    );
  }
}

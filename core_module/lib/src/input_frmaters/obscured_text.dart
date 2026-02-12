import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class ObscuredText extends TextInputFormatter {
  ValueNotifier<String> valor;
  String obscuredText;

  ObscuredText({required this.valor, this.obscuredText = '•'});

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    String novoValor = newValue.text;

    if (novoValor.length > valor.value.length) {
      String newchar = novoValor.replaceAll(obscuredText, "");
      valor.value += newchar;
    } else if (novoValor.length < valor.value.length) {
      valor.value = valor.value.substring(0, valor.value.length - 1);
    }

    String obscured = List.filled(novoValor.length, obscuredText).join();

    return newValue.copyWith(
      text: obscured,
    );
  }
}

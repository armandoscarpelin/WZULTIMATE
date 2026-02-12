import 'dart:developer' as dev;
// import 'package:app_user/src/config/base_data.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';

class InternaParceirosController {
  final MovimentacaoRepository movimentacaoRepository;

  InternaParceirosController({required this.movimentacaoRepository});

  String formatarValor(double valor) {
    final formatador = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'WZ ',
      decimalDigits: 2,
    );
    return formatador.format(valor);
  }

  Future<void> popUpSucesso(context, valor, nome) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text('Transação efetuada com sucesso para - $nome'),
          content: Text.rich(
            TextSpan(
              text: "Transação no valor de ",
              style: const TextStyle(fontWeight: FontWeight.w900),
              children: [
                TextSpan(
                  text: formatarValor(valor!),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomePage(),
                  ),
                  (route) => false, // Remove todas as telas da pilha
                );
              },
              // onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> movimentacao(Movimento movimento, context, String nome) async {
    await movimentacaoRepository.novaMovimentacao(movimento, context, nome);
  }

  Future<bool?> popUpConfirma(
    Movimento movimento,
    context,
    String nome,
    double valor,
  ) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmação'),
        content: const Text('Você tem certeza que deseja continuar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              await movimentacao(movimento, context, nome);
              popUpSucesso(context, valor, nome);
            },
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
  }

  Future<int> retornaIdUsuario() async {
    final prefs = await SharedPreferences.getInstance();
    var idUsuario = prefs.getInt("id");
    return idUsuario!;
  }

  String formatarCreditos(String creditos) {
    try {
      final valor = double.parse(creditos);
      final formatador = NumberFormat.currency(locale: 'pt_BR', symbol: 'WZ');
      return formatador.format(valor);
    } catch (e) {
      return "";
    }
  }

  double funcPorcentagem(
      TextEditingController controllerReais, double porcentagem) {
    double vlrCompra = double.tryParse(controllerReais.text) ?? 0.0;

    // Calculando o valor da porcentagem
    double resultado = vlrCompra * (porcentagem / 100);

    return resultado;
  }

  void abrirLink(String src) async {
    dev.log(src);
    final Uri url = Uri.parse(src);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      dev.log('Nenhum app disponível para abrir a URL.');
    }
  }
}

// import 'package:wizmoney/src/config/base_data.dart';
import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/interna_parceiros_controller.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'dart:developer' as dev;

// import 'dart:developer' as dev;

class InternaEnvioCredito extends StatefulWidget {
  final Parceiro parceiro;

  const InternaEnvioCredito({super.key, required this.parceiro});

  @override
  InternaEnvioCreditoState createState() => InternaEnvioCreditoState();
}

class InternaEnvioCreditoState extends State<InternaEnvioCredito> {
  InternaParceirosController pageController = InternaParceirosController(
    movimentacaoRepository: HttpMovimentacaoRepository(
      url: Urls.urlMain,
    ),
  );

  TextEditingController controllerCred = TextEditingController();
  TextEditingController controllerReaistotal = TextEditingController();
  TextEditingController controllerReais = TextEditingController();
  TextEditingController controllerObserv = TextEditingController();
  double? creditos;
  double valorCompra = 0;
  double valorMaximoCreditos = 0;

  @override
  void initState() {
    super.initState();
    controllerCred.text = valorMaximoCreditos.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final NumberFormat currencyFormat =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).appBarTheme.backgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.account_circle,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Enviando para - ${widget.parceiro.nome}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              // ignore: deprecated_member_use
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            // color: Theme.of(context).textTheme.bodyLarge?.color,
                            width: 2,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black12,
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Text(
                          "${widget.parceiro.desconto!.toStringAsFixed(0)}% OFF",
                          style: TextStyle(
                            fontSize: 28,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Valor da compra',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                  TextField(
                    controller: controllerReais,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'R\$ 00,00',
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 2),
                      ),
                    ),
                    style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color),
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly, // Apenas números
                    ],
                    onChanged: (value) {
                      if (value.isEmpty) {
                        controllerReais.text = 'R\$ 0,00';
                        controllerReais.selection = TextSelection.fromPosition(
                          TextPosition(
                            offset: controllerReais.text.length,
                          ),
                        );
                        return;
                      }

                      // Converte valor digitado para double corretamente
                      double valor = double.tryParse(value) ?? 0;
                      valor = valor / 100; // Ajusta para formato decimal

                      // Atualiza o TextField com o valor formatado
                      String formatted = currencyFormat.format(valor);
                      controllerReais.value = TextEditingValue(
                        text: formatted,
                        selection:
                            TextSelection.collapsed(offset: formatted.length),
                      );

                      // Calcula o valor de créditos e atualiza o outro campo
                      setState(() {
                        valorCompra = valor;
                        valorMaximoCreditos =
                            valorCompra * (widget.parceiro.desconto! / 100);
                        //   controllerCred.text =
                        //       valorMaximoCreditos.toStringAsFixed(2);
                        controllerCred.text =
                            "WZ ${valorMaximoCreditos.toStringAsFixed(2).replaceAll(".", ",")}";

                        controllerReaistotal.text =
                            "R\$ ${(valorCompra - valorMaximoCreditos).toStringAsFixed(2).replaceAll(".", ",")}";
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Wiz a enviar',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                  TextField(
                    controller: controllerCred,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'WZ 00,00',
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 2),
                      ),
                    ),
                    style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color),
                    inputFormatters: [
                      MonetaryMask(),
                    ],
                    onChanged: (value) {
                      setState(() {
                        creditos = double.tryParse(value);
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Dinheiro a pagar',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                  TextField(
                    controller: controllerReaistotal,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'R\$ 00,00',
                      hintStyle: const TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 2),
                      ),
                    ),
                    style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color),
                    // inputFormatters: [],
                    onChanged: (value) {
                      setState(() {
                        creditos = double.tryParse(value);
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Observação da venda',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                  ),
                  TextField(
                    controller: controllerObserv,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'opcional',
                      hintStyle: const TextStyle(color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(width: 2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          'Cancelar',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () async {
                          String valorFormatado = controllerCred.text
                              .replaceAll("WZ ", "")
                              .replaceAll(",",
                                  "."); // Troca apenas a vírgula decimal por ponto
                          double? valorFinal = double.tryParse(valorFormatado);
                          debugPrint("Valor formatado: $valorFinal");

                          if (valorFinal != null && valorFinal > 0) {
                            Movimento novoMovimento = Movimento(
                              idParceiro: widget.parceiro.id,
                              idDestino: widget.parceiro.idUsuario,
                              tipoDestino: "P",
                              valor: valorFinal,
                              observacao: controllerObserv.text,
                            );
                            pageController.movimentacao(
                                novoMovimento, context, widget.parceiro.nome!);

                            await pageController.popUpSucesso(
                                context, valorFinal, widget.parceiro.nome);
                            Navigator.pushAndRemoveUntil(
                              // ignore: use_build_context_synchronously
                              context,
                              MaterialPageRoute(
                                builder: (context) => const HomePage(),
                              ),
                              (route) =>
                                  false, // Remove todas as telas anteriores
                            );
                            dev.log("fehchou as telas");
                          } else {
                            debugPrint("Erro ao converter o valor");
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const HomePage()),
                              (route) =>
                                  false, // Remove todas as telas anteriores
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Theme.of(context).appBarTheme.backgroundColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 30, vertical: 12),
                        ),
                        child: const Text(
                          'Confirmar',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

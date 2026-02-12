import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/user_controller.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/encontra_usuario.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'dart:developer' as dev;

class EnviarWiz extends StatefulWidget {
  final String valorUsuario;
  const EnviarWiz({super.key, required this.valorUsuario});

  @override
  State<EnviarWiz> createState() => _EnviarWizState();
}

UserController userController = UserController(
  movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.urlMain),
  usuarioRepository: HttpUserRepository(
    baseUrl: Urls.urlMain,
  ),
);

class _EnviarWizState extends State<EnviarWiz> {
  TextEditingController envController = TextEditingController(text: "WZ 00,00");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const DrawerUserPage(),
              ),
              (route) => false,
            );
          },
          icon: const Icon(Icons.close),
        ),
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                const Text(
                  "Qual é o valor da \ntranferência?",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text.rich(
                  TextSpan(
                    text: "Saldo da conta ",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                    children: [
                      TextSpan(
                        text: userController
                            .formatarCreditos(widget.valorUsuario),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  controller: envController,
                  decoration: const InputDecoration(
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.black87),
                    ),
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    MonetaryMask(),
                  ],
                ),
                const SizedBox(height: 25),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    iconSize: 50,
                    onPressed: () {
                      String valorFormatado = envController.text
                          .replaceAll("WZ ", "")
                          .replaceAll(".", "")
                          .replaceAll(",", ".");

                      double? valorFinal = double.tryParse(valorFormatado);
                      double? saldoDisponivel =
                          double.tryParse(widget.valorUsuario);

                      dev.log("💰 Valor digitado: $valorFinal");
                      dev.log("💼 Saldo disponível: $saldoDisponivel");

                      if (valorFinal == null || saldoDisponivel == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Erro ao processar valores. Tente novamente."),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      if (valorFinal > saldoDisponivel) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                "Saldo insuficiente para esta transferência."),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EncontraUsuario(
                            valor: valorFinal,
                            valorUsuario: widget.valorUsuario,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.arrow_circle_right_outlined,
                      color: Colors.green,
                      size: 50,
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

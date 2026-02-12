import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/drawerUser_controller.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/enviar_wiz.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/final_transacao.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/lista_usuarios_personalizada.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:intl/intl.dart';
import 'dart:developer' as dev;

class EncontraUsuario extends StatefulWidget {
  final double valor;
  final String valorUsuario;

  const EncontraUsuario({
    super.key,
    required this.valor,
    required this.valorUsuario,
  });

  @override
  State<EncontraUsuario> createState() => _EncontraUsuarioState();
}

class _EncontraUsuarioState extends State<EncontraUsuario> {
  final TextEditingController usuariosController = TextEditingController();
  final DraweruserController drawerController = DraweruserController(
    userRepository: HttpUserRepository(baseUrl: Urls.urlMain),
    usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
    parceiroRepository: HttpParceiroRepository(url: Urls.urlMain),
  );

  List<Usuario> usuariosFiltrados = [];

  Future<void> buscarUsuarioNoBackend() async {
    final chave = usuariosController.text.trim();
    if (chave.length != 11 || !RegExp(r'^[0-9]+$').hasMatch(chave)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Insira exatamente 11 dígitos numéricos."),
        ),
      );
      return;
    }

    try {
      final usuarios = await drawerController.buscarUsuariosPorCpf(chave);
      setState(() {
        usuariosFiltrados = usuarios;
      });
    } catch (e) {
      dev.log("❌ Erro ao buscar usuários: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Erro ao buscar usuários.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final valorFormatado =
        NumberFormat("#,##0.00", "pt_BR").format(widget.valor);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const EnviarWiz(valorUsuario: ""),
              ),
            );
          },
          icon: const Icon(Icons.close),
        ),
      ),
      body: Container(
        constraints: const BoxConstraints(maxWidth: 600),
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: "Para quem você quer \n",
                  style: const TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w900,
                  ),
                  children: [
                    const TextSpan(
                      text: "transferir ",
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    TextSpan(
                      text: "WZ $valorFormatado?",
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Text.rich(
                TextSpan(
                  text: "Encontre um usuário ",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "ou inicie uma ",
                      style: TextStyle(fontSize: 20),
                    ),
                    TextSpan(
                      text: "nova transferência",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: usuariosController,
                keyboardType: TextInputType.number,
                maxLength: 11,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(11),
                ],
                decoration: const InputDecoration(
                  labelText: 'Chave de transferência',
                  counterText: '',
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.black87),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: buscarUsuarioNoBackend,
                child: const Text("Buscar usuário"),
              ),
              const SizedBox(height: 20),
              const Text("Selecione"),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: usuariosFiltrados.length,
                itemBuilder: (context, index) {
                  final usuario = usuariosFiltrados[index];
                  return ListaUsuariosPersonalizada(
                    usuario: usuario,
                    funcao: () {
                      if (widget.valor != 0) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FinalTransacao(
                              usuario: usuario,
                              valor: widget.valor,
                            ),
                          ),
                        );
                      } else {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              titlePadding: const EdgeInsets.only(top: 16),
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              title: const Column(
                                children: [
                                  Icon(Icons.error_outline,
                                      size: 48, color: Colors.redAccent),
                                  SizedBox(height: 10),
                                  Text(
                                    "Ops...",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              content: const Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      "Houve um erro ao tentar iniciar uma transação."),
                                  SizedBox(height: 12),
                                  Text("Possíveis motivos:",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text("• Sem saldo disponível;"),
                                  Text("• Transação sem valor;"),
                                  SizedBox(height: 12),
                                  Text(
                                      "Caso o erro persista, entre em contato com o suporte!"),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text(
                                    "Fechar",
                                    style: TextStyle(
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

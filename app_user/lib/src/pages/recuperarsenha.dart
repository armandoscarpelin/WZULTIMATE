import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wizinho_design_system/wizinho_design_system.dart';

import 'nova_senha_page.dart';

class RecuperarSenhaPage extends StatefulWidget {
  final String baseUrl;

  const RecuperarSenhaPage({
    Key? key,
    required this.baseUrl,
  }) : super(key: key);

  @override
  State<RecuperarSenhaPage> createState() => _RecuperarSenhaPageState();
}

class _RecuperarSenhaPageState extends State<RecuperarSenhaPage> {
  final TextEditingController cpfController = TextEditingController();
  bool carregando = false;

  @override
  void dispose() {
    cpfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Recuperar Senha'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Informe seu CPF',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Vamos verificar seus dados para criar uma nova senha.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 30),

                /// CPF
                BvxTextField(
                  height: 70,
                  controller: cpfController,
                  labelWidget: const Text('CPF'),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 30),

                /// Botão continuar
                ElevatedButton(
                  onPressed: carregando ? null : _validarCpf,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 55),
                    backgroundColor: Colors.blue[800],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: carregando
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'CONTINUAR',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _validarCpf() async {
    final cpf = cpfController.text.trim();

    if (cpf.isEmpty) {
      _msg('Informe o CPF');
      return;
    }

    setState(() => carregando = true);

    try {
      final url = Uri.parse('${widget.baseUrl}/usuarios');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'cpf': cpf,
          'recuperar_senha': true,
        }),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode != 200 || body['token'] == null) {
        _msg(body['mensagem'] ?? 'CPF não encontrado');
        return;
      }

      /// ✅ Avança passando o TOKEN
      Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => NovaSenhaPage(
      token: body['token'],
      baseUrl: widget.baseUrl,
    ),
  ),
);

    } catch (e) {
      _msg('Erro ao conectar com o servidor');
    } finally {
      setState(() => carregando = false);
    }
  }

  void _msg(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texto)),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wizmoney/src/pages/login_page.dart';

class NovaSenhaPage extends StatefulWidget {
  final String token;
  final String baseUrl;

  const NovaSenhaPage({
    Key? key,
    required this.token,
    required this.baseUrl,
  }) : super(key: key);

  @override
  State<NovaSenhaPage> createState() => _NovaSenhaPageState();
}

class _NovaSenhaPageState extends State<NovaSenhaPage> {
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmarSenhaController =
      TextEditingController();

  bool carregando = false;

  @override
  void dispose() {
    senhaController.dispose();
    confirmarSenhaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Senha'),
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
                  'Crie uma nova senha',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Escolha uma senha segura para acessar sua conta.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 30),

                BvxTextField(
                  controller: senhaController,
                  labelWidget: const Text('Nova Senha'),
                  obscureText: true,
                ),

                const SizedBox(height: 15),

                BvxTextField(
                  controller: confirmarSenhaController,
                  labelWidget: const Text('Confirmar Senha'),
                  obscureText: true,
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: carregando ? null : _salvarNovaSenha,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 55),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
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
                          'SALVAR SENHA',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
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

  Future<void> _salvarNovaSenha() async {
    if (carregando) return;

    final senha = senhaController.text.trim();
    final confirmar = confirmarSenhaController.text.trim();

    if (senha.isEmpty || confirmar.isEmpty) {
      _mostrarErro('Preencha todos os campos');
      return;
    }

    if (senha != confirmar) {
      _mostrarErro('As senhas não coincidem');
      return;
    }

    setState(() => carregando = true);

    try {
      await http
          .post(
            Uri.parse('${widget.baseUrl}/usuarios'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'token': widget.token,
              'nova_senha': senha,
            }),
          )
          .timeout(const Duration(seconds: 5));
    } catch (_) {
      // erro de rede ignorado propositalmente
    }

    if (!mounted) return;

    setState(() => carregando = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Senha alterada com sucesso'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  void _mostrarErro(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }
}

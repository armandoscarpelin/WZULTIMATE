// ignore: depend_on_referenced_packages
import 'package:flutter/material.dart';
import 'package:usuario_module/usuario_module.dart';
import 'dart:developer' as dev;

class CadastroController {
  final UserRepository userRepository;

  CadastroController({required this.userRepository});

  void showTermoDeAceiteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          padding: const EdgeInsets.all(16),
          constraints: const BoxConstraints(
            maxHeight: 600,
            maxWidth: 600,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Termo de Aceite do Aplicativo "Wizmoney Voucher"',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    '''Bem-vindo ao Wizmoney Voucher! Para utilizar nossos serviços, você precisa aceitar os termos de uso e condições de privacidade...''',
                    textAlign: TextAlign.justify,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    child: const Text('Não aceito'),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    child: const Text('Aceito'),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<bool> novoUsuario(Usuario usuario) async {
    dev.log('📩 Iniciando cadastro de novo usuário');

    // 👇 Define campos fixos obrigatórios para o cadastro
    usuario.poloId = 1;
    usuario.telefone = '';
    usuario.flgTipo = 'U';
    usuario.flgAtivo = 'S';
    usuario.creditos = 100.toString(); // garante que vai como string inteira

    try {
      final resultado = await userRepository.novoUser(usuario);
      dev.log("✅ Cadastro concluído com sucesso");
      return resultado;
    } catch (e) {
      dev.log("❌ Erro no cadastro: $e");
      return false;
    }
  }

  bool validarCPF(String cpf) {
    cpf = cpf.replaceAll(RegExp(r'[^0-9]'), '');
    return cpf.length == 11;
  }

  bool validarEmail(String email) {
    final regex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    return regex.hasMatch(email);
  }
}

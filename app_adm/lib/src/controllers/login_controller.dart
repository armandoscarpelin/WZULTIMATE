import 'dart:convert';

import 'package:app_adm/src/pages/home_page.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:dependency_module/dependency_module.dart';
import 'dart:developer' as dev;

class LoginController {
  final AuthRepositorys _authRepository;

  LoginController({
    required AuthRepositorys authRepository,
  }) : _authRepository = authRepository;

  void login(BuildContext context, String usuarioText, String senha) async {
    try {
      // if (usuario.flgTipo == "A") {}
      SharedPreferences pref = await SharedPreferences.getInstance();

      var resposta = await _authRepository.login(usuarioText, senha);

      User usuario = User.fromJson(
        jsonDecode(
          utf8.decode(
            base64.decode(
              resposta["body"],
            ),
          ),
        ),
      );
      dev.log("aqui porra");

      dev.log("CONTROLLER: ${usuario.usuario}");
      dev.log("Token recebido: ${resposta["token"]}");

      if (usuario.id != null) {
        await pref.setInt("id", usuario.id!);
      }

      if (usuario.poloId != null) {
        await pref.setInt("poloId", usuario.poloId!);
      }

      if (usuario.cpf != null) {
        await pref.setString("cpf", usuario.cpf!);
      }
      if (usuario.usuario != null) {
        await pref.setString("user", usuario.usuario!);
        // BaseData.user = usuario.usuario!;
      }

      // Armazena o token de autenticação
      if (resposta["token"] != null) {
        await pref.setString("token", resposta["token"]);
      }

      // Redireciona para a HomePage
      if (context.mounted && usuario.flgTipo == "A") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const HomePage(),
          ),
        );
      }
    } catch (e) {
      // Tratamento de erro - exibe um alerta para o usuário
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Erro de Login"),
            content: Text(e.toString()),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    }
  }
}

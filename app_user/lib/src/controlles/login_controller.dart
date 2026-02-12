import 'dart:convert';
import 'dart:developer' as dev;

import 'package:wizmoney/src/config/base_data.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:auth_module/auth_module.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';

class LoginController {
  final AuthRepositorys _authRepository;

  LoginController({
    required AuthRepositorys authRepository,
  }) : _authRepository = authRepository;

  void login(BuildContext context, String usuarioText, String senha) async {
    try {
      SharedPreferences pref = await SharedPreferences.getInstance();

      var resposta = await _authRepository.login(usuarioText, senha);

      User usuario = User.fromJson(
          jsonDecode(utf8.decode(base64.decode(resposta["body"]))));
      dev.log("aqui porra");

      dev.log("CONTROLLER: ${usuario.usuario}");
      dev.log("Token recebido: ${resposta["token"]}");

      if (usuario.id != null) {
        await pref.setInt("id", usuario.id!);
        BaseData.id = usuario.id!;
      }
      if (usuario.poloId != null) {
        await pref.setInt("polo_id", usuario.poloId!);
        // BaseData.id = usuario.id!;
      }
      if (usuario.cpf != null) {
        await pref.setString("cpf", usuario.cpf!);
      }
      if (usuario.flgTipo != null) {
        await pref.setString("flg_tipo", usuario.flgTipo!);
        BaseData.tipo = usuario.flgTipo!;
      }
      if (usuario.creditos != null) {
        await pref.setString("creditos", usuario.creditos!);
        BaseData.creditos = usuario.creditos!;
      }
      if (usuario.senha != null) {
        await pref.setString("senha", usuario.senha!);
        BaseData.senha = usuario.senha!;
      }
      if (usuario.usuario != null) {
        await pref.setString("user", usuario.usuario!);
        BaseData.user = usuario.usuario!;
      }
      // Armazena o token de autenticação
      if (resposta["token"] != null) {
        await pref.setString("token", resposta["token"]);
        dev.log("token salvo: ${pref.getString("token")}");
      }

      dev.log("ID DO POLO: ${pref.getInt("polo_id")}");
      dev.log("MEU ID ${pref.getInt("id")}");
      dev.log("MEU TIPO USUARIO ${pref.getString("flg_tipo")}");
      dev.log("MEU NOME USUARIO ${pref.getString("user")}");

      // Redireciona para a HomePage
      if (context.mounted) {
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

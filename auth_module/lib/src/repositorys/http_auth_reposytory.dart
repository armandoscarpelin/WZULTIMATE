import 'dart:convert';
import 'dart:developer' as dev;
import 'package:auth_module/src/repositorys/auth_repositorys.dart';
import 'package:dependency_module/dependency_module.dart';

class HttpAuthReposytory extends AuthRepositorys {
  @override
  String baseUrl;

  HttpAuthReposytory({required this.baseUrl});

  @override
  Future<Map<String, dynamic>> login(String usuario, String senha) async {
    var urlString = "$baseUrl/auths";
    var url = Uri.parse(urlString);

    dev.log("Login URL: $urlString");

    var body = jsonEncode({"usuario": usuario, "senha": senha});

    var response = await post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );
    dev.log("Body $body");

    dev.log("Response status: ${response.statusCode}");
    dev.log("Response body: ${response.body}");

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 400) {
      throw Exception("Usuário ou senha incorretos.");
    } else if (response.statusCode == 403) {
      throw Exception("Usuário bloqueado.");
    } else {
      // Outro erro
      throw Exception("Erro ao fazer login. Tente novamente mais tarde.");
    }
  }

}

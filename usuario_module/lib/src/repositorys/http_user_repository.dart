import 'dart:convert';
import 'dart:developer' as dev;

import 'package:dependency_module/dependency_module.dart';
import 'package:usuario_module/usuario_module.dart';

class HttpUserRepository extends UserRepository {
  @override
  String baseUrl;

  HttpUserRepository({required this.baseUrl});

  @override
  Future<List<Usuario>> buscarUsuariosPorId() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    var id = prefs.getInt("id");

    String urlString = "$baseUrl/usuarios/id/$id";
    dev.log("➡️ GET: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      final responseBody = utf8.decode(response.bodyBytes);
      dev.log("🧾 Response: $responseBody");

      final decoded = jsonDecode(responseBody);

      if (decoded is Map && decoded.containsKey('erro')) {
        throw Exception('Erro do servidor: ${decoded['erro']}');
      }

      if (decoded is Map<String, dynamic>) {
        return [Usuario.fromJson(decoded)];
      }

      if (decoded is List) {
        return decoded.map<Usuario>((json) => Usuario.fromJson(json)).toList();
      }

      throw Exception('Formato inesperado de resposta do servidor');
    } catch (e) {
      dev.log("❌ Erro buscarUsuariosPorId: $e");
      throw Exception('Erro ao buscar usuários por ID: $e');
    }
  }

  @override
  Future<List<Usuario>> buscarUsuarios() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token"); // Recupera o token do SharedPreferences

    String urlString = "$baseUrl/usuarios/polo";
    dev.log("➡️ GET: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      final responseBody = utf8.decode(response.bodyBytes);
      dev.log("🧾 Response: $responseBody");

      final decoded = jsonDecode(responseBody);

      if (decoded is Map && decoded.containsKey('erro')) {
        throw Exception('Erro do servidor: ${decoded['erro']}');
      }

      if (decoded is Map<String, dynamic>) {
        return [Usuario.fromJson(decoded)];
      }

      if (decoded is List) {
        return decoded.map<Usuario>((json) => Usuario.fromJson(json)).toList();
      }

      throw Exception('Formato inesperado de resposta do servidor');
    } catch (e) {
      dev.log("❌ Erro buscarUsuarios: $e");
      throw Exception('Erro ao buscar usuários: $e');
    }
  }

  @override
  Future<List<Usuario>> buscarUsuariosPorCpf(String cpf) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    String urlString = "$baseUrl/usuarios/cpf/$cpf";
    dev.log("➡️ GET: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      final responseBody = utf8.decode(response.bodyBytes);
      dev.log("🧾 Response: $responseBody");

      final decoded = jsonDecode(responseBody);

      if (decoded is Map && decoded.containsKey('erro')) {
        throw Exception('Erro do servidor: ${decoded['erro']}');
      }

      if (decoded is Map<String, dynamic>) {
        return [Usuario.fromJson(decoded)];
      }

      if (decoded is List) {
        return decoded.map<Usuario>((json) => Usuario.fromJson(json)).toList();
      }

      throw Exception('Formato inesperado de resposta do servidor');
    } catch (e) {
      dev.log("❌ Erro buscarUsuariosPorCpf: $e");
      throw Exception('Erro ao buscar usuários por CPF: $e');
    }
  }

  @override
  Future<bool> atualizarUsuarios(Usuario usuario) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    String urlString = "$baseUrl/usuarios/${usuario.id}";
    dev.log("➡️ PUT: $urlString");

    String body = jsonEncode({
      "polo_id": 1,
      "usuario": usuario.usuario,
      "email": usuario.email,
      "senha": usuario.senha,
      "telefone": usuario.telefone,
      "cpf": usuario.cpf,
      "creditos": usuario.creditos,
      "flgTipo": usuario.flgTipo,
      "flgAtivo": usuario.flgAtivo,
    }); // autenticação das auterações do usuário. 

    dev.log("📤 Body: $body");

    try {
      var response = await put(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );

      final responseBody = utf8.decode(response.bodyBytes);

      if (response.statusCode == 200) {
        dev.log('✅ Usuário atualizado com sucesso!');
        return true;
      } else {
        dev.log('❌ Erro ao atualizar usuário: $responseBody');
        return false;
      }
    } catch (e) {
      dev.log('❌ Ocorreu um erro: $e');
      return false;
    }
  }

  @override
  Future<bool> novoUsuario(Usuario usuario) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    String urlString = "$baseUrl/usuarios";
    dev.log("➡️ POST: $urlString");

    String body = jsonEncode({
      "polo_id": usuario.poloId ?? 1,
      "usuario": usuario.usuario,
      "senha": usuario.senha,
      "telefone": usuario.telefone,
      "cpf": usuario.cpf,
      "email": usuario.email,
      "creditos": usuario.creditos,
      "flgTipo": usuario.flgTipo,
      "flgAtivo": "S",
    });

    dev.log("📤 Body: $body");

    try {
      var response = await post(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );

      final responseBody = utf8.decode(response.bodyBytes);

      if (response.statusCode == 200) {
        dev.log('✅ Usuário adicionado com sucesso!');
        return true;
      } else {
        dev.log('❌ Erro ao adicionar usuário: $responseBody');
        return false;
      }
    } catch (e) {
      dev.log('❌ Ocorreu um erro: $e');
      return false;
    }
  }

  @override
  Future<bool> novoUser(Usuario usuario) async {
    var token =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpZCI6IjMiLCJmbGdfdGlwbyI6IlUifQ==.71lOlaZuub3HyL9p9cwxwcPFonbLxWMIXnHOpAcmJF8=';
    String urlString = "$baseUrl/usuarios";
    dev.log("➡️ POST: $urlString");

    String body = jsonEncode({
      "polo_id": usuario.poloId ?? 1,
      "usuario": usuario.usuario,
      "senha": usuario.senha,
      "telefone": usuario.telefone,
      "cpf": usuario.cpf,
      "email": usuario.email,
      "creditos": usuario.creditos,
      "flgTipo": usuario.flgTipo,
      "flgAtivo": "S",
    });

    dev.log("📤 Body: $body");

    try {
      var response = await post(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );

      final responseBody = utf8.decode(response.bodyBytes);

      if (response.statusCode == 200) {
        dev.log('✅ Usuário adicionado com sucesso!');
        return true;
      } else {
        dev.log('❌ Erro ao adicionar usuário: $responseBody');
        return false;
      }
    } catch (e) {
      dev.log('❌ Ocorreu um erro: $e');
      return false;
    }
  }

  @override
  Future<bool> atualizaCreditos(List<int?> ids, double credito) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    String urlString = "$baseUrl/usuarios/credito";
    dev.log("➡️ PUT: $urlString");

    String body = jsonEncode({
      "ids": ids,
      "credito": credito,
    });

    dev.log("📤 Body: $body");

    try {
      var response = await put(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );

      final responseBody = utf8.decode(response.bodyBytes);

      if (response.statusCode == 200) {
        dev.log('✅ Créditos atualizados com sucesso!');
        return true;
      } else {
        dev.log('❌ Erro ao atualizar créditos: $responseBody');
        return false;
      }
    } catch (e) {
      dev.log('❌ Ocorreu um erro: $e');
      return false;
    }
  }

  /// 🗑️ NOVO: Excluir o usuário logado (DELETE /usuarios/id/{id})
  /// Mantém o padrão do backend e dos outros métodos (token/id vindos do SharedPreferences).
  Future<bool> excluirUsuarioLogado() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    final id = prefs.getInt("id");

    if (token == null || id == null) {
      dev.log("❌ Token ou ID ausentes no SharedPreferences.");
      return false;
    }

    final urlString = "$baseUrl/usuarios/id/$id";
    dev.log("🗑️ DELETE: $urlString");

    try {
      final response = await delete(
        Uri.parse(urlString),
        headers: {"Authorization": "Bearer $token"},
      );

      final responseBody = utf8.decode(response.bodyBytes);
      dev.log("🧾 DELETE status: ${response.statusCode}");
      dev.log("🧾 DELETE body: $responseBody");

      if (response.statusCode == 200 || response.statusCode == 204) {
        dev.log('✅ Usuário excluído com sucesso!');
        return true;
      } else {
        dev.log('❌ Erro ao excluir usuário: $responseBody');
        return false;
      }
    } catch (e) {
      dev.log('❌ Ocorreu um erro ao excluir usuário: $e');
      return false;
    }
  }
}

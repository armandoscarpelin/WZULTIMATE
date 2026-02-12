import 'dart:convert';

import 'package:categoria_module/src/models/categoria.dart';
import 'package:categoria_module/src/repositorys/categoria_repository.dart';
import 'package:dependency_module/dependency_module.dart';
import 'dart:developer' as dev;

class HttpCategoriaRepository extends CategoriaRepository {
  @override
  String baseUrl;

  HttpCategoriaRepository({required this.baseUrl});

  @override
  Future<List<Categoria>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    List<Categoria> categorias = [];

    String urlString = "$baseUrl/categorias";

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);

          for (var jsonItem in jsonResponse) {
            Categoria categoria = Categoria.fromJson(jsonItem);
            categorias.add(categoria);
          }
          // dev.log("$categorias");
          return categorias;

        case 203:
          throw Exception('Há outro dispositivo logado');

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar parceiros: $e');
    }
  }

  @override
  Future<bool> deleteCategoria(int id) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    String urlString = "$baseUrl/categorias/$id";

    try {
      var uri = Uri.parse(urlString);
      var response =
          await delete(uri, headers: {"Authorization": "Bearer $token"});

      switch (response.statusCode) {
        case 200:
          break;

        case 203:
          throw Exception('Há outro dispositivo logado');

        case 500:
          // throw Exception(
          //     'Erro de sql, provavelmente a categoria esta sendo usada');
          return false;

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar parceiros: $e');
    }

    return true;
  }

  @override
  Future<bool> adicionarCategoria(String nome) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    String urlString = "$baseUrl/categorias";
    String body = jsonEncode(
      {
        "nome": nome,
        "flg_ativo": "S",
      },
    );
    // print("aqui");
    dev.log(urlString);
    dev.log(body);

    try {
      var response = await post(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );
      if (response.statusCode == 200) {
        dev.log('Parceiro adicionado com sucesso!');
        return true;
      } else {
        dev.log('Erro ao adicionar parceiro: ${response.body}');
        return false;
      }
    } catch (e) {
      dev.log('Ocorreu um erro: $e');
      return false;
    }
  }
}

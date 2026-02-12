import 'dart:convert';

import 'package:dependency_module/dependency_module.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'dart:developer' as dev;

class HttpParceiroRepository extends ParceiroRepository {
  @override
  String url;

  HttpParceiroRepository({required this.url});

  @override
  //retorna uma lista de parceiros
  Future<List<Parceiro>> getId(int id) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    List<Parceiro> parceiros = [];

    String urlString = "$url/parceiros/id/$id";

    dev.log(" url de parceiros $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      dev.log(response.body);
      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);

          for (var jsonItem in jsonResponse) {
            Parceiro parceiro = Parceiro.fromJson(jsonItem);
            parceiros.add(parceiro);
          }
          dev.log("id do polo parceiro: ${prefs.getInt("poloId")}");
          dev.log("id do polo parceiro ||: ${prefs.getInt("polo_id")}");
          return parceiros
              .where((parceiro) =>
                  parceiro.idPolo == prefs.getInt("poloId") ||
                  parceiro.idPolo == prefs.getInt("polo_id"))
              .toList();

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
Future<List<Parceiro>> getAll() async {
  final prefs = await SharedPreferences.getInstance();
  var token = prefs.getString("token");

  List<Parceiro> parceiros = [];

  String urlString = "$url/parceiros";
  dev.log("url de parceiros $urlString");

  try {
    var uri = Uri.parse(urlString);
    var response =
        await get(uri, headers: {"Authorization": "Bearer $token"});

    dev.log(response.body);

    if (response.statusCode == 200) {
      List<dynamic> jsonResponse = json.decode(response.body);

      for (var jsonItem in jsonResponse) {
        parceiros.add(Parceiro.fromJson(jsonItem));
      }

      // ✅ NÃO filtra aqui
      return parceiros;
    }

    if (response.statusCode == 203) {
      throw Exception('Há outro dispositivo logado');
    }

    throw Exception("Erro de servidor");

  } catch (e) {
    throw Exception('Erro ao buscar parceiros: $e');
  }
}


  @override
  Future<bool> editarParceiro(Parceiro parceiro) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    if (parceiro.idPolo == null) {
      dev.log('Erro: ID_Polo não pode ser null');
      return false;
    }

    String urlString = "$url/parceiros/${parceiro.id}";
    dev.log(urlString);
    String body = jsonEncode(
      {
        "id_polo": parceiro.idPolo,
        "id_usuario": parceiro.idUsuario,
        "nome": parceiro.nome,
        "telefone": parceiro.telefone,
        "observacao": parceiro.observacao,
        "desconto": parceiro.desconto,
        "logo": parceiro.logo ?? "https://api.bvxtecnologia.com.br/img/null",
        "flg_ativo": parceiro.flgAtivo,
        "endereco": parceiro.endereco,
        "categorias": parceiro.categorias,
      },
    );

    dev.log(body);

    try {
      var response = await put(
        Uri.parse(urlString),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer $token"
        },
        body: body,
      );

      if (response.statusCode == 200) {
        if (response.body.contains("Erro")) {
          dev.log('Erro ao atualizar parceiro: ${response.body}');
          return false;
        }
        dev.log('Parceiro atualizado com sucesso!');
        return true;
      } else {
        dev.log('Erro ao atualizar parceiro: ${response.body}');
        return false;
      }
    } catch (e) {
      dev.log('Ocorreu um erro: $e');
      return false;
    }
  }

  @override
  Future<bool> novoParceiro(Parceiro parceiro) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    String urlString = "$url/parceiros";
    String body = jsonEncode(
      {
        "id_polo": parceiro.idPolo,
        "id_usuario": parceiro.idUsuario,
        "nome": parceiro.nome,
        "telefone": parceiro.telefone,
        "observacao": parceiro.observacao,
        "desconto": parceiro.desconto,
        "logo": "https://api.bvxtecnologia.com.br/img/${parceiro.logo}",
        "flg_ativo": "S",
        "endereco": parceiro.endereco,
        "categorias": parceiro.categorias,
      },
    );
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

import 'dart:convert';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'dart:developer' as dev;
import 'package:movimentacao_module/movimentacao_module.dart';

class HttpMovimentacaoRepository extends MovimentacaoRepository {
  @override
  String url;

  HttpMovimentacaoRepository({required this.url});

  @override
  Future<bool> novaMovimentacao(
      Movimento movimento, BuildContext context, String nome) async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    var flgTipo = prefs.getString("flg_tipo");
    var idPolo = prefs.getInt("polo_id");
    var id = prefs.getInt("id");

    String urlString = "$url/movimentos";
    String body = jsonEncode({
      "id_parceiro": movimento.idParceiro,
      "id_origem": id,
      "tipo_origem": flgTipo,
      "id_destino": movimento.idDestino,
      "tipo_destino": movimento.tipoDestino,
      "valor": movimento.valor,
      "observacao": movimento.observacao,
      "id_polo": idPolo
    });

    dev.log("meu id: $id");
    dev.log("flg tipo $flgTipo");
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
        return true;
      } else {
        dev.log('Erro ao efetuar movimento: ${response.body}');
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        final mensagemErro = errorData['mensagemErro'] ?? '';

        if (mensagemErro.toString().contains("Saldo insuficiente")) {
          if (context.mounted) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Saldo insuficiente'),
                  content: Text(
                      'Não foi possível finalizar a transação por falta de saldo.'),
                  actions: [
                    TextButton(
                      child: Text('OK'),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                );
              },
            );
          }
        }
        return false;
      }
    } catch (e) {
      dev.log('Ocorreu um erro: $e');
      return false;
    }
  }

  @override
  Future<List<Movimento>> movimentosPernsonalizados() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");
    var id = prefs.getInt("id");

    // ✅ Logs adicionados
    dev.log("🧾 ID do usuário logado: $id");
    dev.log("🔐 Token usado: $token");

    List<Movimento> movimentos = [];

    String urlString = "$url/movimentos/extrato/$id";
    dev.log("🌐 URL da requisição: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      dev.log("📦 Status: ${response.statusCode}");
      dev.log("📨 Corpo da resposta: ${response.body}");

      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);
          for (var jsonItem in jsonResponse) {
            Movimento movimento = Movimento.fromJsonP(jsonItem);
            movimentos.add(movimento);
          }
          return movimentos;

        case 203:
          throw Exception('Há outro dispositivo logado');

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar movimentos: $e');
    }
  }

  @override
  Future<List<Movimento>> moviemntosAdm() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    List<Movimento> movimentos = [];
    String urlString = "$url/movimentos/adm";
    dev.log("🌐 URL ADM: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      dev.log("📦 ADM Status: ${response.statusCode}");
      dev.log("📨 ADM Body: ${response.body}");

      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);
          for (var jsonItem in jsonResponse) {
            Movimento movimento = Movimento.fromJsonAdm(jsonItem);
            movimentos.add(movimento);
          }
          return movimentos;

        case 203:
          throw Exception('Há outro dispositivo logado');

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar movimentos ADM: $e');
    }
  }

  @override
  Future<List<Movimento>> creditosEmMovimentos() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    List<Movimento> movimentos = [];
    String urlString = "$url/movimentos/saldo";
    dev.log("🌐 URL saldo: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      dev.log("📦 SALDO Status: ${response.statusCode}");
      dev.log("📨 SALDO Body: ${response.body}");

      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);
          for (var jsonItem in jsonResponse) {
            Movimento movimento = Movimento.fromJsonCreditos(jsonItem);
            movimentos.add(movimento);
          }
          return movimentos;

        case 203:
          throw Exception('Há outro dispositivo logado');

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar créditos: $e');
    }
  }

  // 🔹 Novo método para buscar todos os movimentos
  @override
  Future<List<Movimento>> todosMovimentos() async {
    final prefs = await SharedPreferences.getInstance();
    var token = prefs.getString("token");

    List<Movimento> movimentos = [];
    String urlString = "$url/movimentos/extrato/all"; // endpoint esperado
    dev.log("🌐 URL TODOS: $urlString");

    try {
      var uri = Uri.parse(urlString);
      var response =
          await get(uri, headers: {"Authorization": "Bearer $token"});

      dev.log("📦 TODOS Status: ${response.statusCode}");
      dev.log("📨 TODOS Body: ${response.body}");

      switch (response.statusCode) {
        case 200:
          List<dynamic> jsonResponse = json.decode(response.body);
          for (var jsonItem in jsonResponse) {
            Movimento movimento = Movimento.fromJsonAdm(jsonItem);
            movimentos.add(movimento);
          }
          return movimentos;

        case 203:
          throw Exception('Há outro dispositivo logado');

        default:
          throw Exception("Erro de servidor, tratar com o suporte");
      }
    } catch (e) {
      throw Exception('Erro ao buscar todos os movimentos: $e');
    }
  }

  String formatarValor(double valor) {
    final formatador = NumberFormat.currency(
      locale: 'pt_BR',
      symbol: 'WZ ',
      decimalDigits: 2,
    );
    return formatador.format(valor);
  }
}

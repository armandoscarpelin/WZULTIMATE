import 'package:flutter/widgets.dart';
import 'package:movimentacao_module/movimentacao_module.dart';

abstract class MovimentacaoRepository {
  abstract String url;

  Future<bool> novaMovimentacao(
      Movimento movimento, BuildContext context, String cc);

  Future<List<Movimento>> movimentosPernsonalizados();
  Future<List<Movimento>> moviemntosAdm();
  Future<List<Movimento>> creditosEmMovimentos();

  // 🔹 Novo método para buscar todos os movimentos
  Future<List<Movimento>> todosMovimentos();
}

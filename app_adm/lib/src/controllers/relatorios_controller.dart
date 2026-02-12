import 'package:dependency_module/dependency_module.dart';
import 'package:movimentacao_module/movimentacao_module.dart';

class RelatoriosController {
  final MovimentacaoRepository movimentacaoRepository;

  RelatoriosController({required this.movimentacaoRepository});

  Future<List<Movimento>> relatoriosAdm() async {
    return await movimentacaoRepository.moviemntosAdm();
  }

  Future<List<Movimento>> relatoriosTodos() async {
    return await movimentacaoRepository.todosMovimentos();
  }

  Future<List<Movimento>> creditosAtivos() async {
    return await movimentacaoRepository.creditosEmMovimentos();
  }

  String formatarDataHora(String data) {
    try {
      DateTime dateTime = DateTime.parse(data);
      return "${dateTime.day.toString().padLeft(2, '0')}/"
          "${dateTime.month.toString().padLeft(2, '0')}/"
          "${dateTime.year} "
          "${dateTime.hour.toString().padLeft(2, '0')}:"
          "${dateTime.minute.toString().padLeft(2, '0')}:"
          "${dateTime.second.toString().padLeft(2, '0')}";
    } catch (e) {
      return "Data inválida";
    }
  }

  String formatarValor(double valor) {
    final formatador = NumberFormat.currency(locale: 'pt_BR', symbol: 'WZ');
    return formatador.format(valor);
  }

  String formatarCreditos(String creditos) {
    try {
      final valor = double.parse(creditos);
      final formatador = NumberFormat.currency(locale: 'pt_BR', symbol: 'WZ');
      return formatador.format(valor);
    } catch (e) {
      return "Erro ao formatar";
    }
  }
}

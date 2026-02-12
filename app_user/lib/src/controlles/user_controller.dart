import 'package:dependency_module/dependency_module.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:usuario_module/usuario_module.dart';

class UserController {
  final MovimentacaoRepository movimentacaoRepository;
  final UserRepository usuarioRepository;

  UserController(
      {required this.movimentacaoRepository, required this.usuarioRepository});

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
      return "";
    }
  }

  Future<List<Movimento>> listaPersonalizadaMov() async {
    return await movimentacaoRepository.movimentosPernsonalizados();
  }

  Future<List<Usuario>> usuarioId() async {
    return await usuarioRepository.buscarUsuariosPorId();
  }

  /// 🗑️ Exclui a conta do usuário logado no backend
  /// - Chama HttpUserRepository.excluirUsuarioLogado()
  /// - Lança Exception se falhar (para ser tratada na UI)
  Future<void> excluirConta() async {
    // usamos dynamic para não exigir mudança na interface UserRepository agora
    final repo = usuarioRepository as dynamic;

    if (repo.excluirUsuarioLogado == null) {
      throw Exception(
          "Repositório não suporta exclusão do usuário logado (método ausente).");
    }

    final bool ok = await repo.excluirUsuarioLogado();
    if (ok != true) {
      throw Exception("Falha ao excluir a conta do usuário.");
    }
  }
}

import 'package:usuario_module/usuario_module.dart';

abstract class UserRepository {
  abstract String baseUrl;

  Future<List<Usuario>> buscarUsuarios();

  Future<List<Usuario>> buscarUsuariosPorId();

  Future<List<Usuario>> buscarUsuariosPorCpf(String cpf); // ✅ ADICIONADO

  Future<bool> atualizarUsuarios(Usuario usuario);

  Future<bool> novoUsuario(Usuario usuario);

  Future<bool> novoUser(Usuario usuario);

  Future<bool> atualizaCreditos(List<int?> ids, double creditos);
}

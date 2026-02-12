import 'package:usuario_module/usuario_module.dart';
import 'dart:developer' as dev;

class TesteUserRepository extends UserRepository {
  @override
  String baseUrl;

  TesteUserRepository({required this.baseUrl});

  @override
  Future<Usuario?> buscarUsuarioPorId(int id, String token) async {
    dev.log("🔍 Teste buscarUsuarioPorId: id=$id, token=$token");

    if (id == 1) {
      return Usuario(
        id: 1,
        poloId: 1,
        usuario: 'usuario_teste',
        senha: '123456',
        telefone: '11999999999',
        email: 'teste@email.com',
        cpf: '00000000000',
        creditos: '100.00',
        flgTipo: 'U',
        flgAtivo: 'S',
      );
    }

    return null;
  }

  @override
  Future<List<Usuario>> buscarUsuariosPorCpf(String cpf) async {
    dev.log("🔍 Teste buscarUsuariosPorCpf: cpf=$cpf");

    if (cpf == '00000000000') {
      return [
        Usuario(
          id: 1,
          poloId: 1,
          usuario: 'usuario_teste',
          senha: '123456',
          telefone: '11999999999',
          email: 'teste@email.com',
          cpf: '00000000000',
          creditos: '100.00',
          flgTipo: 'U',
          flgAtivo: 'S',
        )
      ];
    }

    return [];
  }

  @override
  Future<List<Usuario>> buscarUsuarios() async {
    throw UnimplementedError();
  }

  @override
  Future<List<Usuario>> buscarUsuariosPorId() {
    throw UnimplementedError();
  }

  @override
  Future<bool> atualizarUsuarios(Usuario usuario) {
    throw UnimplementedError();
  }

  @override
  Future<bool> novoUsuario(Usuario usuario) {
    throw UnimplementedError();
  }

  @override
  Future<bool> novoUser(Usuario usuario) {
    throw UnimplementedError();
  }

  @override
  Future<bool> atualizaCreditos(List<int?> ids, double creditos) {
    throw UnimplementedError();
  }
}

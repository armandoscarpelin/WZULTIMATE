import 'package:parceiro_module/src/models/parceiro.dart';
import 'package:parceiro_module/src/repositorys/parceiro_repository.dart';

class TesteParceiroRepository extends ParceiroRepository {
  @override
  String url;

  TesteParceiroRepository({required this.url});

  @override
  Future<List<Parceiro>> getAll() async {
    return List.filled(
      12,
      Parceiro(
        id: 1,
        idUsuario: 1,
        logo:
            "https://logowik.com/content/uploads/images/subway-20028043.logowik.com.webp",
        nome: "SubWay",
        desconto: 15.0,
      ),
    );
  }
  
  @override
  Future<bool> editarParceiro(Parceiro parceiro) {
    throw UnimplementedError();
  }
  
  @override
  Future<bool> novoParceiro(Parceiro parceiro) {
    throw UnimplementedError();
  }
  
  @override
  Future<List<Parceiro>> getId(int id) {
    throw UnimplementedError();
  }
  
}

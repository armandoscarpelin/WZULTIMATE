import 'package:categoria_module/src/models/categoria.dart';

abstract class CategoriaRepository {
  abstract String baseUrl;
  Future<List<Categoria>> getAll();

  Future<bool> deleteCategoria(int id);

  Future<bool> adicionarCategoria(String nome);
}

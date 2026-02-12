import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';

class CategoriaController {
  final CategoriaRepository categoriaRepository;

  CategoriaController({required this.categoriaRepository});
  List<Categoria> listaCategorias = [];

  Future<List<Categoria>> buscarCategoria() async {
    return listaCategorias = await categoriaRepository.getAll();
  }

  Future<bool> deletarCategoria(int id) async {
    return await categoriaRepository.deleteCategoria(id);
  }

  Future<bool> showCategoriaPopup(BuildContext context) async {
    TextEditingController categoriaController = TextEditingController();
    bool sucesso = false;

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Adicionar Categoria'),
        content: TextField(
          controller: categoriaController,
          decoration: const InputDecoration(
            labelText: 'Nome da Categoria',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              final categoria = categoriaController.text.trim();
              if (categoria.isNotEmpty) {
                final sucesso =
                    await categoriaRepository.adicionarCategoria(categoria);

                // ignore: use_build_context_synchronously
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(sucesso
                        ? 'Categoria salva com sucesso!'
                        : 'Erro ao salvar categoria!'),
                    backgroundColor: sucesso ? Colors.green : Colors.red,
                  ),
                );
                // ignore: use_build_context_synchronously
                Navigator.of(context).pop();
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    return sucesso;
  }
}

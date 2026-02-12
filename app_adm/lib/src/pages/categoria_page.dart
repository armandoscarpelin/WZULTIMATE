import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/categoria_controller.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'dart:developer' as dev;

class CategoriaPage extends StatefulWidget {
  final ResponsiveSystem responsive;
  const CategoriaPage({super.key, required this.responsive});

  @override
  State<CategoriaPage> createState() => _CategoriaPageState();
}

class _CategoriaPageState extends State<CategoriaPage> {
  CategoriaController categoriaController = CategoriaController(
    categoriaRepository: HttpCategoriaRepository(baseUrl: Urls.mainUrl),
  );

  @override
  void initState() {
    super.initState();
    carregaCategorias();
  }

  Future<void> carregaCategorias() async {
    try {
      // dev.log('aquui');
      await categoriaController.buscarCategoria();
      setState(() {});
    } catch (e) {
      dev.log("Erro ao carregar categorias: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Categorias',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await categoriaController.showCategoriaPopup(context);
              await carregaCategorias();
              dev.log('aqui1');
            },
            icon: const Icon(Icons.add),
            tooltip: 'Adicionar Categoria',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              'Lista de Categorias',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: categoriaController.listaCategorias.isEmpty
                  ? const Center(
                      child: Text(
                        "Nenhuma categoria encontrada.",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: categoriaController.listaCategorias.length,
                      itemBuilder: (context, index) {
                        final categoria =
                            categoriaController.listaCategorias[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: const Icon(Icons.category,
                                color: Color.fromARGB(255, 75, 75, 75)),
                            title: Text(categoria.nome ?? 'Sem nome'),
                            trailing: IconButton(
                              onPressed: () async {
                                dev.log("Excluir categoria: ${categoria.id}");
                                bool sucesso = await categoriaController
                                    .deletarCategoria(categoria.id!);
                                await carregaCategorias();
                                // ignore: use_build_context_synchronously
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(sucesso
                                        ? 'Categoria excluida com sucesso!'
                                        : 'ERRO - Alguns parceiros utilizam essa categoria!'),
                                    backgroundColor:
                                        sucesso ? Colors.green : Colors.red,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

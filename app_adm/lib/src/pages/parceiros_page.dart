import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/parceiro_controller.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'dart:developer' as dev;

class ParceirosPage extends StatefulWidget {
  final ResponsiveSystem responsive;
  const ParceirosPage({super.key, required this.responsive});

  @override
  State<ParceirosPage> createState() => _ParceirosPageState();
}

class _ParceirosPageState extends State<ParceirosPage> {
  ParceiroController pageController = ParceiroController(
    parceiroRepository: HttpParceiroRepository(url: Urls.poloUrl),
    categoriaRepository: HttpCategoriaRepository(
      baseUrl: Urls.poloUrl,
    ),
  );

  TextEditingController parceiroController = TextEditingController();
  List<Parceiro> todosParceiros = [];
  List<Parceiro> parceirosFiltrados = [];

  Future<void> carregaParceiros() async {
    try {
      await pageController.getDados();
      setState(() {
        todosParceiros = pageController.parceiros;
        parceirosFiltrados = pageController.parceiros;
      });
    } catch (e) {
      dev.log("Erro ao buscar usuários: $e");
    }
  }

  void filtraParceiros(String filtro) {
    setState(() {
      parceirosFiltrados = todosParceiros.where((parceiro) {
        final nome = parceiro.nome?.toLowerCase() ?? '';
        final telefone = parceiro.telefone?.toLowerCase() ?? '';
        final filtroLower = filtro.toLowerCase();
        return nome.contains(filtroLower) || telefone.contains(filtroLower);
      }).toList();
    });
  }

  @override
  void initState() {
    super.initState();
    carregaParceiros();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parceiros"),
        actions: [
          IconButton(
            onPressed: () async {
              await pageController.novoParceiro(
                context,
                Parceiro(id: 0, idUsuario: 0, categorias: []),
                pageController.categorias,
              );
              await carregaParceiros();
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          TextFormField(
            controller: parceiroController,
            decoration: InputDecoration(
              labelText: 'Busque por um parceiro',
              prefixIcon: const Icon(Icons.search),
              labelStyle: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge?.color,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.grey),
              ),
            ),
            onChanged: filtraParceiros,
          ),
          const Padding(padding: EdgeInsets.all(16.0)),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: parceirosFiltrados.length,
              itemBuilder: (context, index) {
                final parceiro = parceirosFiltrados[index];
                return Column(
                  children: [
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.account_circle),
                      title: Text(parceiro.nome ?? 'Nome indisponível'),
                      subtitle: Text(pageController.formatarNumeroCelular(
                          parceiro.telefone ?? 'Telefone indisponível')),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () async {
                              await pageController.popUpDelete(
                                  context, parceiro);
                              await carregaParceiros();
                            },
                          ),
                          const Icon(Icons.menu),
                        ],
                      ),
                      onTap: () async {
                        await pageController.editarParceiro(
                          context,
                          parceiro,
                          pageController.categorias,
                          isSmall: widget.responsive.isSmall,
                        );
                        await carregaParceiros();
                      },
                    ),
                    const Divider(height: 0),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

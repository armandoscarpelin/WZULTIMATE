import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/home_controller.dart';
import 'package:wizmoney/src/pages/parceiros_page.dart';
import 'package:wizmoney/src/pages/subpages/parceiros_page/interna_parceiros_page.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

// imports extras para saldo
import 'package:wizmoney/src/controlles/user_controller.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:usuario_module/usuario_module.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController _homeController = HomeController(
    HttpParceiroRepository(url: Urls.urlMain), 
    HttpCategoriaRepository(baseUrl: Urls.urlMain),
  );

  final UserController _userController = UserController(
    movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.urlMain),
    usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  );

  late Future Function() getTodosParceiros;

  @override
  void initState() {
    super.initState();
    getTodosParceiros = _homeController.getAllParceiros;
  }

  Future<void> _handLeRefresh() async {
    await getTodosParceiros();
    if (mounted) setState(() {}); 
    return await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          "WIZMONEY",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            shadows: [
              Shadow(
                color: Colors.black45,
                offset: Offset(2, 2),
                blurRadius: 4,
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _homeController.openMenuPage(context),
            icon: const Icon(
              Icons.person_outline,
              size: 30,
            ),
          )
        ],
        centerTitle: true,
      ),
      body: LiquidPullToRefresh(
        onRefresh: _handLeRefresh,
        color: Theme.of(context).appBarTheme.backgroundColor,
        height: 75,
        animSpeedFactor: 3,
        backgroundColor: Colors.white,
        showChildOpacityTransition: false,
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 500),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(50.0),
                topRight: Radius.circular(50.0),
              ),
            ),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FutureBuilder<List<Usuario>>(
                          future: _userController.usuarioId(),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return const Text(
                                "Saldo: ...",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              );
                            } else if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                              return const Text(
                                "Saldo: --",
                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              );
                            }

                            final usuario = snapshot.data!.first;
                            final saldo = _userController.formatarCreditos(usuario.creditos ?? "0");

                            return Text(
                              "Saldo: $saldo",
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            );
                          },
                        ),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[900],
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ParceirosPage(
                                parceiros: _homeController.parceiros ?? [],
                                categorias: _homeController.categorias,
                              ),
                            ),
                          ),
                          child: const Text('Ver todos', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    const Text('   Parceiros', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),

                    // 🛠️ GRID CORRIGIDO: Tipagem alterada para bool e busca na lista do controller
                    FutureBuilder<bool>(
                      future: _homeController.getAllParceiros(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        // Buscamos a lista que o método acabou de preencher no controller
                        final listaExibicao = _homeController.parceiros ?? [];

                        if (listaExibicao.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Text("Nenhum parceiro encontrado"),
                            ),
                          );
                        }

                        return GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          children: listaExibicao.map((parceiro) => InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => InternaParceirosPage(parceiro: parceiro)),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.grey.shade300, width: 1.5),
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.5),
                                    spreadRadius: 2,
                                    blurRadius: 10,
                                    offset: const Offset(2, 4),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: BvxImageNetwork(
                                  height: 150,
                                  src: parceiro.logo ?? "",
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          )).toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
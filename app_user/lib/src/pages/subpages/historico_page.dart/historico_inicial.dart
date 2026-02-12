import 'dart:developer' as dev;

import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:usuario_module/usuario_module.dart';

class HistoricoPage extends StatefulWidget {
  const HistoricoPage({super.key});

  @override
  State<HistoricoPage> createState() => _HistoricoPageState();
}

class _HistoricoPageState extends State<HistoricoPage> {
  final UserController userController = UserController(
    movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.urlMain),
    usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  );

  bool isValorVisivel = false;

  @override
  void initState() {
    super.initState();
    dev.log("📜 HistoricoPage: initState - carregando movimentações");
  }

  @override
  Widget build(BuildContext context) {
    dev.log("📜 HistoricoPage: iniciando build");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Histórico de Movimentações"),
        actions: [
          IconButton(
            icon: Icon(
              isValorVisivel ? Icons.visibility_off : Icons.visibility,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                isValorVisivel = !isValorVisivel;
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Movimento>>(
        future: userController.listaPersonalizadaMov(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            dev.log("❌ Erro ao carregar histórico: ${snapshot.error}");
            return Center(child: Text("Erro: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Nenhum dado retornado"));
          } else if (snapshot.data!.isEmpty) {
            return const Center(child: Text("Lista retornada está vazia"));
          }

          final movimentos = snapshot.data!;
          dev.log("✅ Histórico carregado: ${movimentos.length}");

          return ListView.builder(
            padding: const EdgeInsets.all(14),
            itemCount: movimentos.length,
            itemBuilder: (context, index) {
              final movimento = movimentos[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(60, 169, 169, 169),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            movimento.tipo == "Enviado"
                                ? "Transferência enviada"
                                : "Transferência recebida",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          Text(
                            movimento.nomeOrigem ?? "Nome não disponível",
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).secondaryHeaderColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            userController.formatarDataHora(
                                movimento.dataMovimento ?? ""),
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).secondaryHeaderColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Icon(
                          movimento.tipo == "Enviado"
                              ? Icons.arrow_upward
                              : Icons.arrow_downward,
                          color: movimento.tipo == "Enviado"
                              ? Colors.red
                              : Colors.green,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isValorVisivel
                              ? userController
                                  .formatarValor(movimento.valorP ?? 0.0)
                              : "WZ ****",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: movimento.tipo == "Enviado"
                                ? Colors.red
                                : Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

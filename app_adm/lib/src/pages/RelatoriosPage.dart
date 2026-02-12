import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/relatorios_controller.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class RelatoriosPage extends StatefulWidget {
  final ResponsiveSystem responsive;

  const RelatoriosPage({super.key, required this.responsive});

  @override
  State<RelatoriosPage> createState() => _RelatoriosPageState();
}

class _RelatoriosPageState extends State<RelatoriosPage> {
  RelatoriosController relatoriosController = RelatoriosController(
    movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.mainUrl),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Relatórios")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder<List<Movimento>>(
                future: relatoriosController.creditosAtivos(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Erro: ${snapshot.error}'));
                  } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    var movimento = snapshot.data!.first;
                    return Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green.shade700),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Créditos: ",
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            relatoriosController
                                .formatarValor(movimento.creditosEmMovimentos!),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return const Center(child: Text('Nenhum dado encontrado.'));
                  }
                },
              ),
              const SizedBox(height: 24),
              const Text(
                "Histórico de movimentações",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              FutureBuilder<List<Movimento>>(
                future: relatoriosController.relatoriosTodos(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Erro: ${snapshot.error}'));
                  } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    var movimentos = snapshot.data!;
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: movimentos.length,
                      itemBuilder: (context, index) {
                        var movimento = movimentos[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade300),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        movimento.tipo == "Enviado"
                                            ? "Transferência enviada"
                                            : "Transferência recebida",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            const TextSpan(
                                              text: ' de',
                                            ),
                                            TextSpan(
                                              text: ' ${movimento.nomeOrigem}',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.red.shade700,
                                              ),
                                            ),
                                            const TextSpan(
                                              text: ' para',
                                            ),
                                            TextSpan(
                                              text: ' ${movimento.nomeDestino}',
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.green),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        relatoriosController.formatarDataHora(
                                            movimento.dataMovimento!),
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.black54),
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
                                    const SizedBox(height: 4),
                                    Text(
                                      relatoriosController
                                          .formatarValor(movimento.valorP!),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: movimento.tipo == "Enviado"
                                            ? Colors.red.shade700
                                            : Colors.green.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    return const Center(child: Text('Nenhum dado encontrado.'));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

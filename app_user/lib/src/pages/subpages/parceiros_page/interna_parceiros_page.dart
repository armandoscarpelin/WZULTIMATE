import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/interna_parceiros_controller.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:wizmoney/src/pages/subpages/parceiros_page/internaEnvioCredito.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class InternaParceirosPage extends StatefulWidget {
  final Parceiro parceiro;
  const InternaParceirosPage({super.key, required this.parceiro});

  @override
  State<InternaParceirosPage> createState() => _InternaParceirosPageState();
}

class _InternaParceirosPageState extends State<InternaParceirosPage> {
  InternaParceirosController pageController = InternaParceirosController(
    movimentacaoRepository: HttpMovimentacaoRepository(
      url: Urls.urlMain,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 600,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                // spacing: 12,
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.grey.shade400,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 10,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: BvxImageNetwork(
                            height: 100,
                            src: widget.parceiro.logo ??
                                "https://logowik.com/content/uploads/images/subway-20028043.logowik.com.webp",
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Text(
                    widget.parceiro.nome.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w700, // Fonte mais forte
                      fontSize: 26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Aproveite até ${widget.parceiro.desconto!.toStringAsFixed(0)}% de desconto exclusivo.",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 22),
                  const Divider(thickness: 1.2, color: Colors.grey),
                  Center(
                    child: AnimatedCoupon(
                      desconto: widget.parceiro.desconto ?? 0,
                      page: const HomePage(),
                      telaDestino:
                          InternaEnvioCredito(parceiro: widget.parceiro),
                    ),
                  ),
                  const Divider(thickness: 1.2, color: Colors.grey),
                  const SizedBox(height: 18),
                  // const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 22,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        "Informações de contato:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.phone,
                        size: 22,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        "Telefone: ${widget.parceiro.telefone}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.description,
                        size: 22,
                        color: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.color, // Adapta ao tema
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          widget.parceiro.observacao ??
                              "Sem observações adicionais.",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          pageController.abrirLink(widget.parceiro.endereco!);
        },
        child: Icon(
          Icons.location_on,
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color.fromARGB(255, 4, 15, 44)
              : Colors.white,
        ),
      ),
    );
  }
}

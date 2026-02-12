import 'dart:convert';

import 'package:wizmoney/src/controlles/parceiros_controller.dart';
import 'package:wizmoney/src/pages/subpages/parceiros_page/interna_parceiros_page.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class ParceirosPage extends StatefulWidget {
  final List<Parceiro> parceiros;
  final List<Categoria> categorias;
  const ParceirosPage({
    super.key,
    required this.parceiros,
    required this.categorias,
  });

  @override
  State<ParceirosPage> createState() => _ParceirosPageState();
}

class _ParceirosPageState extends State<ParceirosPage> {
  late ParceirosController _parceirosController;

  @override
  void initState() {
    _parceirosController = ParceirosController(widget.parceiros);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            onPressed: () => _parceirosController.openMenuPage(context),
            icon: const Icon(
              Icons.person_outline,
              size: 30,
            ),
          )
        ],
      ),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 10.0, top: 8.0),
            child: Column(
              children: [
                BvxTextField(
                  height: 60,
                  maxLines: null,
                  expands: true,
                  onChanged: (value) =>
                      _parceirosController.pesquisa.value = value,
                  decoration: const InputDecoration(
                    hintText: "Buscar parceiro pelo nome",
                    hintStyle: TextStyle(color: Colors.grey),
                    suffixIcon: Icon(
                      Icons.search,
                      color: Colors.grey,
                      size: 28,
                    ),
                    contentPadding: EdgeInsets.symmetric(horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ValueListenableBuilder(
                  valueListenable: _parceirosController.codGrupo,
                  builder: (context, codGrupo, _) {
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: widget.categorias.map((categoria) {
                          return BvxFilledButton(
                            radius: 5,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            backgroundColor:
                                categoria.id! == codGrupo ? Colors.grey : null,
                            child: Text(
                              () {
                                try {
                                  return utf8
                                      .decode(categoria.nome!.runes.toList());
                                } catch (e) {
                                  return categoria.nome ?? '';
                                }
                              }(),
                              style: const TextStyle(fontSize: 14),
                            ),
                            onPressed: () {
                              if (_parceirosController.codGrupo.value !=
                                  categoria.id!) {
                                _parceirosController.codGrupo.value =
                                    categoria.id!;
                              } else {
                                _parceirosController.codGrupo.value = null;
                              }
                            },
                          );
                        }).toList(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: _parceirosController.codGrupo,
                    builder: (context, codGrupo, _) {
                      return ValueListenableBuilder(
                        valueListenable: _parceirosController.pesquisa,
                        builder: (context, pesquisa, _) {
                          final parceiros = _parceirosController.getParceiros(
                              pesquisa, codGrupo);
                          return GridView.count(  
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            padding: const EdgeInsets.only(top: 10, bottom: 10),
                            children: parceiros.map((parceiro) {
                              return InkWell(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => InternaParceirosPage(
                                      parceiro: parceiro,
                                    ),
                                  ),
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : Colors.grey[200],
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                    ),
                                    borderRadius: const BorderRadius.all(
                                      Radius.circular(15),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        offset: const Offset(0, 4),
                                        blurRadius: 6,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        child: BvxImageNetwork(
                                          height: 150,
                                          src: parceiro.logo ?? "",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

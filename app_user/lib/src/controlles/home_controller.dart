import 'package:wizmoney/src/pages/subpages/drawer_user_page.dart';
import 'package:wizmoney/src/pages/subpages/parceiros_page/interna_parceiros_page.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class HomeController {
  final ParceiroRepository _parceiroRepository;
  final CategoriaRepository _categoriaRepository;

  List<Parceiro>? parceiros;
  List<Categoria> categorias = [];

  HomeController(ParceiroRepository parceiroRepository,
      CategoriaRepository categoriaRepository)
      : _parceiroRepository = parceiroRepository,
        _categoriaRepository = categoriaRepository;

  Future<bool> getAllParceiros() async {
    parceiros = await _parceiroRepository.getAll();
    parceiros?.sort((p1, p2) => p2.desconto!.compareTo(p1.desconto!));
    categorias = await _categoriaRepository.getAll();
    return true;
  }

  List<ParceiroCircularDestaque> destaque(BuildContext context) {
    List<Parceiro> lp = parceiros ?? [];
    lp.sort((p1, p2) => p2.desconto!.compareTo(p1.desconto!));
    return lp
        .take(10)
        .map(
          (parceiro) => ParceiroCircularDestaque(
            parceiro: parceiro,
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InternaParceirosPage(parceiro: parceiro),
              ),
            ),
          ),
        )
        .toList();
  }

  void openMenuPage(BuildContext context) {
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => const DrawerUserPage()));
  }
}

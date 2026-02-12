import 'package:wizmoney/src/pages/subpages/drawer_user_page.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';

class ParceirosController {
  ValueNotifier<String?> pesquisa = ValueNotifier(null);
  ValueNotifier<int?> codGrupo = ValueNotifier(null);
  List<Parceiro> parceiros = [];

  ParceirosController(this.parceiros);

  List<Parceiro> getParceiros(String? pesquisa, int? codGrupo) {
    if (pesquisa != null && pesquisa.isNotEmpty) {
      return parceiros.where((parceiro) {
        return parceiro.nome!.toLowerCase().contains(pesquisa.toLowerCase());
      }).toList();
    }

    if (codGrupo != null) {
      return parceiros
          .where(
              (parceiro) => (parceiro.categorias?.contains(codGrupo)) ?? false)
          .toList();
    }
    return parceiros;
  }

  void openMenuPage(BuildContext context) {
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => const DrawerUserPage()));
  }
}

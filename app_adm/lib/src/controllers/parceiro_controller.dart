import 'package:app_adm/src/pages/sub_pages/parceiros_pages/editar_parceiros_page.dart';
import 'package:app_adm/src/widgets/deletar.dart';
import 'package:app_adm/src/widgets/form_update_parceiro.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'dart:developer' as dev;

class ParceiroController {
  final ParceiroRepository parceiroRepository;
  final CategoriaRepository categoriaRepository;

  List<Parceiro> _parceiros = [];
  List<Categoria> _categorias = [];
  // List<DropdownButton> dropDowItens = [];

  ParceiroController(
      {required this.parceiroRepository, required this.categoriaRepository});

  Future<void> novoParceiro(
    BuildContext context,
    Parceiro parceiro,
    List<Categoria> categorias, {
    bool isSmall = false,
  }) async {
    if (!isSmall) {
      await showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            constraints: const BoxConstraints(
              minWidth: 300,
              // minHeight: 200,
              maxWidth: 600,
              // maxHeight: 500,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Center(
                  child: Text(
                    'Novo parceiro',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: FormUpdateParceiro(
                    onPressed: (parceiro) async {
                      final sucesso = await adicionarParceiro(parceiro);
                      return sucesso;
                    },
                    parceiro: parceiro,
                    categorias: categorias,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EditarParceirosPage(
              parceiro: parceiro,
              categorias: categorias,
              onPressed: (Parceiro parceiro) async {
                return await adicionarParceiro(parceiro);
              }),
        ),
      );
    }
  }

  Future<void> editarParceiro(
    BuildContext context,
    Parceiro parceiro,
    List<Categoria> categorias, {
    bool isSmall = false,
  }) async {
    if (!isSmall) {
      await showDialog(
        context: context,
        builder: (context) => Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            constraints: const BoxConstraints(
              minWidth: 300,
              // minHeight: 200,
              maxWidth: 600,
              // maxHeight: 500,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                    'Detalhes sobre ${parceiro.nome}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: FormUpdateParceiro(
                    onPressed: (parceiro) async {
                      final sucesso = await atualizarParceiros(parceiro);
                      return sucesso;
                    },
                    parceiro: parceiro,
                    categorias: categorias,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EditarParceirosPage(
              parceiro: parceiro,
              categorias: categorias,
              onPressed: (Parceiro parceiro) async {
                final sucesso = await atualizarParceiros(parceiro);
                return sucesso;
              }),
        ),
      );
    }
  }

  Future<bool> adicionarParceiro(Parceiro parceiro) async {
    return await parceiroRepository.novoParceiro(parceiro);
  }

  String formatarNumeroCelular(String numero) {
    if (numero.length != 11) {
      return numero;
    }

    // Formata o número: (14) 99785-8866
    String ddd = numero.substring(0, 2);
    String primeiraParte = numero.substring(2, 7);
    String segundaParte = numero.substring(7);

    dev.log('($ddd) $primeiraParte-$segundaParte');
    return '($ddd) $primeiraParte-$segundaParte';
  }

  Future<List<Parceiro>> httpGetParceiros() async {
    return await parceiroRepository.getAll();
  }

  Future<bool> atualizarParceiros(Parceiro parceiro) async {
    return await parceiroRepository.editarParceiro(parceiro);
  }

  Future<void> popUpDelete(BuildContext context, Parceiro parceiro) async {
    return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return DeletarItensVendas(
          ontap: () async => await deletaParceiro(parceiro),
          texto: 'Deseja deletar este parceiro?',
        );
      },
    );
  }

  Future<bool> deletaParceiro(Parceiro parceiro) async {
    parceiro.flgAtivo = 'N';
    return await parceiroRepository.editarParceiro(parceiro);
  }

  Future<List<Categoria>> buscarCategoria() async {
    return await categoriaRepository.getAll();
  }

  Future<List<Parceiro>> getParceiro() async {
    return await parceiroRepository.getAll();
  }

  Future<bool> getDados() async {
    try {
      _parceiros = await parceiroRepository.getAll();
      _categorias = await categoriaRepository.getAll();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> getDadosAdm() async {
    try {
      _parceiros = await parceiroRepository.getAll();
      _categorias = await categoriaRepository.getAll();
      return true;
    } catch (e) {
      return false;
    }
  }

  List<Parceiro> get parceiros => _parceiros;
  List<Categoria> get categorias => _categorias;
}

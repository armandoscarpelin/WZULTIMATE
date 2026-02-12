import 'package:app_adm/src/widgets/form_update_parceiro.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';

class EditarParceirosPage extends StatefulWidget {
  final Parceiro parceiro;
  final List<Categoria> categorias;
  final Future<bool> Function(Parceiro parceiro) onPressed;
  const EditarParceirosPage({
    super.key,
    required this.parceiro,
    required this.categorias,
    required this.onPressed,
  });

  @override
  State<EditarParceirosPage> createState() => _EditarParceirosPageState();
}

class _EditarParceirosPageState extends State<EditarParceirosPage> {
  // ParceiroController pageController = ParceiroController(
  //     parceiroRepository: HttpParceiroRepository(url: Urls.poloUrl),
  //     categoriaRepository: HttpCategoriaRepository(baseUrl: Urls.poloUrl));
  late ValueNotifier<Parceiro> vParceiro;

  @override
  void initState() {
    vParceiro = ValueNotifier(widget.parceiro);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detalhes sobre ${widget.parceiro.nome}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FormUpdateParceiro(
        onPressed: (parceiro) async {
          final sucesso = await widget.onPressed(parceiro);
          return sucesso;
        },
        // pageController.atualizarParceiros(widget.parceiro),
        parceiro: widget.parceiro,
        categorias: widget.categorias,
      ),
    );
  }
}

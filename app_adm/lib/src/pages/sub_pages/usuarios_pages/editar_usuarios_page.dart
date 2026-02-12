import 'package:app_adm/src/widgets/form_update_usuario.dart';
import 'package:flutter/material.dart';
import 'package:usuario_module/usuario_module.dart';

class EditarUsuariosPage extends StatefulWidget {
  final Usuario usuario;
  final Future<void> Function(Usuario usuario) onPressed;
  const EditarUsuariosPage({
    super.key,
    required this.usuario,
    required this.onPressed,
  });

  @override
  State<EditarUsuariosPage> createState() => _EditarUsuariosPageState();
}

class _EditarUsuariosPageState extends State<EditarUsuariosPage> {
  late ValueNotifier<Usuario> vParceiro;

  @override
  void initState() {
    vParceiro = ValueNotifier(widget.usuario);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Detalhes sobre ${widget.usuario.usuario} *page',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: FormUpdateUsuario(
        onPressed: (usuario) async {
          await widget.onPressed(usuario);
        },
        // pageController.atualizarParceiros(widget.parceiro),
        usuario: widget.usuario,
      ),
    );
  }
}

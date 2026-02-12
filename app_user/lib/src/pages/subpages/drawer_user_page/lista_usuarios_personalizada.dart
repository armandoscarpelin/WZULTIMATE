import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/drawerUser_controller.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';

class ListaUsuariosPersonalizada extends StatefulWidget {
  final Usuario usuario;
  final VoidCallback funcao;
  const ListaUsuariosPersonalizada(
      {super.key, required this.usuario, required this.funcao});

  @override
  State<ListaUsuariosPersonalizada> createState() =>
      _ListaUsuariosPersonalizadaState();
}

DraweruserController drawereController = DraweruserController(
  userRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  parceiroRepository: HttpParceiroRepository(url: Urls.urlMain),
);

class _ListaUsuariosPersonalizadaState
    extends State<ListaUsuariosPersonalizada> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.person),
      title: Text("${widget.usuario.usuario}"),
      subtitle: Text(
          "CPF ${drawereController.mascararCPF(widget.usuario.cpf ?? 'cpf invalido')}"),
      onTap: widget.funcao,
    );
  }
}

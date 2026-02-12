// ignore: depend_on_referenced_packages
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:app_adm/src/pages/sub_pages/usuarios_pages/editar_usuarios_page.dart';
import 'package:app_adm/src/widgets/deletar.dart';
import 'package:app_adm/src/widgets/form_update_usuario.dart';
import 'package:flutter/material.dart';
import 'package:usuario_module/usuario_module.dart';
import 'dart:developer' as dev;

import 'package:wizinho_design_system/wizinho_design_system.dart';
// import 'package:flutter/services.dart';

class UsuarioController {
  final UserRepository usuarioRepository;

  List<Usuario> _usuario = [];

  UsuarioController({required this.usuarioRepository});

  Future<void> novoUsuario(
    BuildContext context,
    Usuario usuario, {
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
                    'Novo Usuario',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: FormUpdateUsuario(
                    onPressed: (usuario) async {
                      await adicionarUsuario(usuario);
                    },
                    usuario: usuario,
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
          builder: (context) => EditarUsuariosPage(
              usuario: usuario,
              onPressed: (Usuario usuario) async {
                await adicionarUsuario(usuario);
              }),
        ),
      );
    }
  }

  Future<void> adicionarUsuario(Usuario usuario) async {
    await usuarioRepository.novoUsuario(usuario);
  }

  Future<bool> getUsuarios() async {
    try {
      _usuario = await usuarioRepository.buscarUsuarios();
      // _categorias = await categoriaRepository.getAll();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<Usuario>> getUsuarios2() async {
    return await usuarioRepository.buscarUsuarios();
  }

  Future<void> popUpDelete(BuildContext context, Usuario usuario) async {
    return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return DeletarItensVendas(
          ontap: () async => await deletarUsuario(usuario),
          texto: 'Deseja deletar este usuario?',
        );
      },
    );
  }

  Future<bool> deletarUsuario(Usuario usuario) async {
    usuario.flgAtivo = 'N';
    return await usuarioRepository.atualizarUsuarios(usuario);
  }

  Future<void> editarUsuario(
    BuildContext context,
    Usuario parceiro, {
    bool isSmall = false,
  }) async {
    if (true) {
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
                    'Detalhes sobre ${parceiro.usuario}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: FormUpdateUsuario(
                    onPressed: (usuario) async =>
                        await atualizarUsuarios(usuario),
                    usuario: parceiro,
                    // vParceiro: valueParceiro,
                    // categorias: categorias,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  Future<bool> somaCreditos(List<int?> ids, double creditos) async {
    return await usuarioRepository.atualizaCreditos(ids, creditos);
  }

  Future<void> atualizarUsuarios(Usuario usuario) async {
    await usuarioRepository.atualizarUsuarios(usuario);
  }

  final creditosFormatter = MaskTextInputFormatter(
    mask: '##,##,###',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  List<Usuario> get usuario => _usuario;

  Future<bool?> popUpTransferir(
    context,
    List<int?> ids,
    List<String?> nomes,
  ) async {
    final TextEditingController controller = TextEditingController();
    controller.text = "30";
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text("Transferir Créditos"),
            content: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Quantidade de créditos",
              ),
              inputFormatters: [
                MonetaryMask(),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Cancelar",
                  style: TextStyle(color: Colors.black),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () async {
                  final valor = controller.text;
                  final valorFormatado = valor
                      .replaceAll('WZ', '')
                      .replaceAll('.', '')
                      .replaceAll(',', '.')
                      .trim();

                  dev.log("IDs: $ids");
                  dev.log("Valor crecitos: $valorFormatado");
                  await somaCreditos(
                    ids,
                    double.parse(valorFormatado),
                  );
                  // ignore: use_build_context_synchronously
                  Navigator.of(context).pop(true);
                  // await getUsuarios2();
                },
                child: const Text(
                  "Enviar",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

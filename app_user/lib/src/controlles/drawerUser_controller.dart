import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';

class DraweruserController {
  final UserRepository userRepository;
  final UserRepository usuarioRepository;
  final ParceiroRepository parceiroRepository;

  DraweruserController({
    required this.userRepository,
    required this.usuarioRepository,
    required this.parceiroRepository,
  });

  Future<void> atualizarParceiro(Parceiro parceiro) async {
    await parceiroRepository.editarParceiro(parceiro);
  }

  Future<List<Parceiro>> parceiroUsuario(int id) async {
    return await parceiroRepository.getId(id);
  }

  String formataTelefone(String? telefone) {
    if (telefone == null || telefone.isEmpty) return 'Não informado';

    telefone = telefone.replaceAll(RegExp(r'\D'), '');

    if (telefone.length == 11) {
      return '(${telefone.substring(0, 2)}) ${telefone.substring(2, 7)}-${telefone.substring(7)}';
    } else if (telefone.length == 10) {
      return '(${telefone.substring(0, 2)}) ${telefone.substring(2, 6)}-${telefone.substring(6)}';
    } else {
      return telefone;
    }
  }

  Future<List<Usuario>> buscaUsuarios() async {
    return await userRepository.buscarUsuarios();
  }

  /// ✅ Novo método adicionado para busca por CPF (ou chave de transferência)
  Future<List<Usuario>> buscarUsuariosPorCpf(String cpf) async {
    return await userRepository.buscarUsuariosPorCpf(cpf);
  }

  String tipoUsuario(String? tipo) {
    switch (tipo) {
      case 'U':
        return 'Usuário';
      case 'A':
        return 'Administrador';
      case 'P':
        return 'Parceiro';
      case 'C':
        return 'Aluno';
      case 'F':
        return 'Funcionário';
      case 'R':
        return 'Responsável';
      default:
        return 'Não identificado';
    }
  }

  String mascararCPF(String cpf) {
    if (cpf.length != 11) return cpf;
    final meio = cpf.substring(3, 6);
    return "***.$meio.***-**";
  }

  String formataCPF(String cpf) {
    if (cpf.length != 11) return cpf;
    final inicio = cpf.substring(0, 3);
    final meio = cpf.substring(3, 6);
    final meio2 = cpf.substring(6, 9);
    final fim = cpf.substring(9, 11);
    return "$inicio.$meio.$meio2-$fim";
  }

  Future<void> atualizarUsuarios(Usuario usuario) async {
    await usuarioRepository.atualizarUsuarios(usuario);
  }

  Widget infoTile(
    IconData icon,
    String label,
    String? value,
    context,
    void Function(dynamic)? onSave, {
    bool enabled = true,
  }) {
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value ?? 'Não informado'),
      trailing: enabled ? const Icon(Icons.edit, size: 18) : null,
      onTap: enabled
          ? () async {
              final edited = await editField(label, value ?? '', context);
              if (edited != null && edited.trim().isNotEmpty) {
                onSave?.call(edited.trim());
              }
/*************  ✨ Windsurf Command ⭐  *************/
              /// Abre um di logo para editar um campo de texto.
              ///
              /// [label] serve como t tulo do di logo e como texto do bot o "Salvar".
              /// [value]  o valor inicial do campo de texto.
              /// [context] o contexto em que o di logo ser  exibido.
              ///
              /// Retorna o novo valor do campo de texto, ou null se o usu rio cancelar.
/*******  c245e56b-5ee3-4969-8394-895d2ad33f43  *******/
            }
          : null,
    );
  }

  Future<String?> editField(String label, String value, context) async {
    final controller = TextEditingController(text: value);
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Editar $label'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Digite o novo valor'),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, controller.text);
            },
            child: Text(
              'Salvar',
              style: TextStyle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.grey[200],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

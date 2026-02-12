import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/parceiro_controller.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class FormUpdateUsuario extends StatefulWidget {
  // final ValueNotifier<usuario> vusuario;
  final Usuario usuario;
  final Future<void> Function(Usuario usuario) onPressed;
  const FormUpdateUsuario(
      {super.key, required this.usuario, required this.onPressed,});

  @override
  State<FormUpdateUsuario> createState() => _FormUpdateUsuarioState();
}

String formatarData(String dataString) {
  try {
    DateTime data = DateTime.parse(dataString);
    return DateFormat("dd/MM/yyyy HH:mm").format(data);
  } catch (e) {
    return "Data inválida";
  }
}

class _FormUpdateUsuarioState extends State<FormUpdateUsuario> {
  TextEditingController idUsuarioCntroller = TextEditingController();
  TextEditingController poloIdController = TextEditingController();
  TextEditingController usuarioController = TextEditingController();
  TextEditingController telefoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dataController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController tipoUsuarioController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  TextEditingController creditosController = TextEditingController();
  ParceiroController parceiroController = ParceiroController(
    parceiroRepository: HttpParceiroRepository(url: Urls.poloUrl),
    categoriaRepository: HttpCategoriaRepository(
      baseUrl: Urls.poloUrl,
    ),
  );

  @override
  void initState() {
    super.initState();
    poloIdController.text = widget.usuario.poloId.toString();
    idUsuarioCntroller.text =
        widget.usuario.id != null ? widget.usuario.id.toString() : '0';
    usuarioController.text = widget.usuario.usuario ?? "";
    cpfController.text = widget.usuario.cpf ?? "";
    emailController.text = widget.usuario.email ?? "";
    tipoUsuarioController.text = widget.usuario.flgTipo ?? "";
    senhaController.text = widget.usuario.senha ?? "";
    creditosController.text = widget.usuario.creditos ?? "";
    dataController.text = formatarData(widget.usuario.dataCadastro ?? "");
    String telefoneSemMascara = widget.usuario.telefone ?? "";
    telefoneController.text = parceiroController.formatarNumeroCelular(
        telefoneSemMascara.replaceAll(RegExp(r'\D'), ''));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: ListTile(
                  title: const Text(
                    "código:",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: BvxTextField(
                    controller: idUsuarioCntroller,
                    enabled: false,
                  ),
                ),
              ),
              IconButton(
                onPressed: () async {
                  await widget.onPressed(widget.usuario);
                  // ignore: use_build_context_synchronously
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.save),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          // ListTile(
          //   title: const Text(
          //     "codigo polo:",
          //     style: TextStyle(
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          //   subtitle: BvxTextField(
          //     keyboardType: TextInputType.number,
          //     controller: poloIdController,
          //     onChanged: (value) {
          //       widget.usuario.poloId = int.tryParse(value) ?? 1;
          //     },
          //   ),
          // ),
          ListTile(
            title: const Text(
              "Nome:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: usuarioController,
              onChanged: (value) => widget.usuario.usuario = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Senha:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              obscureText: true,
              obscuringCharacter: "*",
              controller: senhaController,
              onChanged: (value) => widget.usuario.senha = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Creditos:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              obscureText: true,
              obscuringCharacter: "•",
              controller: creditosController,
              onChanged: (value) => widget.usuario.creditos = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Telefone:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: (telefoneController),
              onChanged: (value) {
                // Remove qualquer caractere que não seja número
                String numeroSemMascara = value.replaceAll(RegExp(r'\D'), '');

                // Formata o número usando a função do parceiroController
                String numeroFormatado =
                    parceiroController.formatarNumeroCelular(numeroSemMascara);

                // Atualiza o campo com o número formatado
                telefoneController.value = TextEditingValue(
                  text: numeroFormatado,
                  selection:
                      TextSelection.collapsed(offset: numeroFormatado.length),
                );

                // Atualiza o valor não formatado em `widget.parceiro.telefone`
                widget.usuario.telefone = numeroSemMascara;
              },
            ),
          ),
          ListTile(
            title: const Text(
              "E-mail:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: emailController,
              onChanged: (value) => widget.usuario.email = value,
            ),
          ),
          ListTile(
            title: const Text(
              "cpf:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: cpfController,
              onChanged: (value) => widget.usuario.cpf = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Tipo de usuario:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: tipoUsuarioController,
              onChanged: (value) => widget.usuario.flgTipo = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Data cadastrado:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: dataController,
              enabled: false,
            ),
          ),
        ],
      ),
    );
  }
}

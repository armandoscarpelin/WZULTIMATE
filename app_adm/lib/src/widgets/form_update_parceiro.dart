import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/parceiro_controller.dart';
import 'package:app_adm/src/controllers/usuario_controller.dart';
import 'package:categoria_module/categoria_module.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class FormUpdateParceiro extends StatefulWidget {
  // final ValueNotifier<Parceiro> vParceiro;
  final Parceiro parceiro;

  final List<Categoria> categorias;
  final Future<bool> Function(Parceiro parceiro) onPressed;
  const FormUpdateParceiro(
      {super.key,
      required this.categorias,
      // required this.vParceiro,
      required this.parceiro,
      required this.onPressed});

  @override
  State<FormUpdateParceiro> createState() => _FormUpdateParceiroState();
}

class _FormUpdateParceiroState extends State<FormUpdateParceiro> {
  TextEditingController idParceiroController = TextEditingController();
  TextEditingController nomeController = TextEditingController();
  TextEditingController telefoneController = TextEditingController();
  TextEditingController observController = TextEditingController();
  TextEditingController logoController = TextEditingController();
  TextEditingController categoriasController = TextEditingController();
  TextEditingController idUsuarioCntroller = TextEditingController();
  TextEditingController enderecoController = TextEditingController();
  TextEditingController descontoController = TextEditingController();
  TextEditingController idPoloCntroller = TextEditingController();
  UsuarioController usuarioController = UsuarioController(
    usuarioRepository: HttpUserRepository(
      baseUrl: Urls.mainUrl,
    ),
  );
  ParceiroController parceiroController = ParceiroController(
    parceiroRepository: HttpParceiroRepository(url: Urls.poloUrl),
    categoriaRepository: HttpCategoriaRepository(
      baseUrl: Urls.poloUrl,
    ),
  );
  Categoria? categoriaSelecionada;
  List<Usuario> usuarios = [];
  int? usuarioSelecionadoId;
  String? usuarioSelecionadoNome;

  Future<void> carregarDados() async {
    usuarios = await usuarioController.getUsuarios2();
    usuarios.sort((a, b) => b.id!.compareTo(a.id as int));
    setState(() {
      // Verifica se o parceiro já tem um ID de usuário
      if (widget.parceiro.idUsuario != null) {
        var usuario = usuarios.firstWhere(
          (u) => u.id == widget.parceiro.idUsuario,
          orElse: () => Usuario(id: 0, usuario: 'Usuário não encontrado'),
        );

        usuarioSelecionadoId = usuario.id == 0 ? null : usuario.id;
        usuarioSelecionadoNome =
            usuario.id == 0 ? 'Usuário não encontrado' : usuario.usuario;
      } else {
        usuarioSelecionadoId = null;
        usuarioSelecionadoNome = 'Selecione um usuário';
      }
    });
  }

  @override
  void initState() {
    super.initState();
    carregarDados();
    // idUsuarioCntroller.text = widget.parceiro.idUsuario?.toString() ?? "";
    idParceiroController.text = widget.parceiro.id.toString();
    // idUsuarioCntroller.text = widget.parceiro.idUsuario.toString();
    idPoloCntroller.text = widget.parceiro.idPolo.toString();
    descontoController.text = widget.parceiro.desconto != null
        ? widget.parceiro.desconto.toString()
        : '0';
    nomeController.text = widget.parceiro.nome ?? "";

    observController.text = widget.parceiro.observacao ?? "";
    logoController.text = widget.parceiro.logo ?? "";
    enderecoController.text = widget.parceiro.endereco ?? "";
    String telefoneSemMascara = widget.parceiro.telefone ?? "";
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
                    "Id parceiro:",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: BvxTextField(
                    controller: idParceiroController,
                    enabled: false,
                  ),
                ),
              ),
              IconButton(
                onPressed: () async {
                  final sucesso = await widget.onPressed(widget.parceiro);
                  if (sucesso) {
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Salvo com sucesso!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    // ignore: use_build_context_synchronously
                    Navigator.pop(context);
                    
                  } else {
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Erro ao salvar'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }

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
          SizedBox(
            width: double.infinity,
            child: DropdownButtonFormField<int>(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              ),
              hint: Text(usuarioSelecionadoNome ?? 'Selecione um usuário'),
              initialValue: usuarioSelecionadoId,
              items: usuarios
                  .map(
                    (usuario) => DropdownMenuItem<int>(
                      value: usuario.id,
                      child: Text(usuario.usuario ?? ''),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  usuarioSelecionadoId = value;
                  usuarioSelecionadoNome =
                      usuarios.firstWhere((u) => u.id == value).usuario;
                  widget.parceiro.idUsuario = value;
                });
              },
            ),
          ),
          //   ListTile(
          //     title: const Text(
          //       "Usuário:",
          //       style: TextStyle(
          //         fontWeight: FontWeight.bold,
          //       ),
          //     ),
          //     subtitle: BvxTextField(
          //       keyboardType: TextInputType.number,
          //       controller: idUsuarioCntroller,
          //       onChanged: (value) =>
          //           widget.parceiro.idUsuario = int.tryParse(value),
          //     ),
          //   ),
          ListTile(
            title: const Text(
              "Id Polo:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              keyboardType: TextInputType.number,
              controller: idPoloCntroller,
              onChanged: (value) =>
                  widget.parceiro.idPolo = int.tryParse(value),
            ),
          ),
          ListTile(
            title: const Text(
              "Nome:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: nomeController,
              onChanged: (value) => widget.parceiro.nome = value,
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
                widget.parceiro.telefone = numeroSemMascara;
              },
            ),
          ),
          ListTile(
            title: const Text(
              "Desconto:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              keyboardType: TextInputType.number,
              controller: descontoController,
              onChanged: (value) =>
                  widget.parceiro.desconto = double.parse(value),
            ),
          ),
          ListTile(
            title: const Text(
              "Observação:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: observController,
              onChanged: (value) => widget.parceiro.observacao = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Endereço:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: enderecoController,
              onChanged: (value) => widget.parceiro.endereco = value,
            ),
          ),
          ListTile(
            title: const Text(
              "Logo:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: BvxTextField(
              controller: logoController,
              onChanged: (value) => widget.parceiro.logo = value,
            ),
          ),
          Column(
            children: [
              DropdownButtonHideUnderline(
                child: DropdownButton<Categoria>(
                  hint: const Text("Selecione uma categoria"),
                  value: categoriaSelecionada,
                  items: widget.categorias
                      .where(
                        (categoria) => !widget.parceiro.categorias!
                            .contains(categoria.id!),
                      )
                      .map(
                        (categoria) => DropdownMenuItem(
                          value: categoria,
                          child: Text(
                            categoria.nome.toString(),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (Categoria? novaCategoria) {
                    setState(
                      () {
                        categoriaSelecionada = novaCategoria;
                        if (categoriaSelecionada != null) {
                          // Adiciona a categoria no parceiro
                          widget.parceiro.categorias!
                              .add(categoriaSelecionada!.id!);
                          categoriaSelecionada = null; // Reseta a seleção
                        }
                      },
                    );
                  },
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: widget.categorias
                      .where(
                        (categoria) =>
                            widget.parceiro.categorias!.contains(categoria.id!),
                      )
                      .map(
                        (categoria) => Row(
                          children: [
                            Card(
                              margin: const EdgeInsets.symmetric(
                                vertical: 4.0,
                                horizontal: 16.0,
                              ),
                              elevation: 4,
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      categoria.nome
                                          .toString(), //esse é o nome da categoria
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () {
                                        setState(() {
                                          //o .remove tem a função de remover a categoria do vParceiro, já que ele é a lista de parceiro
                                          widget.parceiro.categorias!
                                              .remove(categoria.id!);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

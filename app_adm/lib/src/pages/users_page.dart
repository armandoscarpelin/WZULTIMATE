import 'dart:ui';

import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/usuario_controller.dart';
import 'package:flutter/material.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
import 'dart:developer' as dev;

class UsersPage extends StatefulWidget {
  final ResponsiveSystem responsive;

  const UsersPage({super.key, required this.responsive});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  UsuarioController pageController = UsuarioController(
    usuarioRepository: HttpUserRepository(
      baseUrl: Urls.mainUrl,
    ),
  );
  TextEditingController usuariosController = TextEditingController();

  late Future<bool> futureGetDados;

  final List<Color> cores = [
    const Color.fromARGB(255, 0, 116, 211),
    const Color.fromARGB(255, 126, 22, 15),
    const Color.fromARGB(255, 179, 163, 24),
    const Color.fromARGB(255, 33, 133, 36),
    Colors.black,
    const Color.fromARGB(255, 55, 30, 122)
  ];
  final List<String> tipoUsuario = [
    "ADMINISTRADOR",
    "USUÁRIO",
    "PARCEIRO",
    "FUNCIONÁRIO",
    "RESPONSÁVEL",
    "ALUNO",
  ];
  List<String> tipoUsuarioCodigos = [
    'A', // ADIMIN
    'U', // USUÁRIO
    'P', // PARCEIRO
    'F', // FUNCIONÁRIO
    'R', // RESPONSÁVEL
    'C', // ALUNO
  ];

  List<Usuario> todosUsuarios = [];
  List<Usuario> usuariosFiltrados = [];
  List<Usuario> usuariosSelecionados = [];
  String? tipoSelecionado;

  Future<void> carregaUsuarios() async {
    try {
      final resultado = await pageController.getUsuarios2();
      setState(() {
        todosUsuarios = resultado;
        usuariosFiltrados = resultado; // exibira todos inicialmente
      });
    } catch (e) {
      return dev.log("erro ao buscar usuarios $e");
    }
  }

  void filtrarPorTipo(String tipoCodigo) {
    setState(
      () {
        tipoSelecionado = tipoCodigo;
        usuariosFiltrados = todosUsuarios
            .where((usuario) => usuario.flgTipo == tipoCodigo)
            .toList();
      },
    );
  }

  void filtraUsuarios(String filtro) {
    setState(
      () {
        usuariosFiltrados = todosUsuarios.where(
          (usuario) {
            final nome = usuario.usuario?.toLowerCase() ?? '';
            final cpf = usuario.cpf?.toLowerCase() ?? '';
            final email = usuario.email?.toLowerCase() ?? '';
            final filtroLower = filtro.toLowerCase();

            return nome.contains(filtroLower) ||
                cpf.contains(filtroLower) ||
                email.contains(filtroLower);
          },
        ).toList();
      },
    );
  }

  @override
  void initState() {
    super.initState();
    futureGetDados = pageController.getUsuarios();
    carregaUsuarios();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Usuarios",
        ),
        actions: [
          Row(
            children: [
              IconButton(
                onPressed: () async {
                  await pageController.novoUsuario(
                    context,
                    Usuario(),
                  );
                  setState(() {
                    futureGetDados = pageController.getUsuarios();
                  });
                },
                icon: const Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            SizedBox(
              height: 50,
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tipoUsuario.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              tipoSelecionado == tipoUsuarioCodigos[index]
                                  // ignore: deprecated_member_use
                                  ? cores[index % cores.length].withOpacity(0.5)
                                  : cores[index % cores.length], // cor padrão
                        ),
                        onPressed: () {
                          setState(() {
                            // Se já estiver selecionado, desmarca e mostra tudo
                            if (tipoSelecionado == tipoUsuarioCodigos[index]) {
                              tipoSelecionado = null;
                              usuariosFiltrados = List.from(
                                  todosUsuarios); // ou recarrega via Future
                            } else {
                              tipoSelecionado = tipoUsuarioCodigos[index];
                              filtrarPorTipo(
                                  tipoSelecionado!); // função que filtra a lista
                            }
                          });

                          dev.log("Selecionado: ${tipoSelecionado ?? 'TODOS'}");
                        },
                        child: Text(
                          tipoUsuario[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            TextFormField(
              controller: usuariosController,
              decoration: InputDecoration(
                labelText: 'Busque por um usuario',
                prefixIcon: const Icon(Icons.search),
                labelStyle: TextStyle(
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
              onChanged: (valor) {
                filtraUsuarios(valor);
              },
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    backgroundColor: const Color.fromARGB(255, 56, 56, 56),
                  ),
                  onPressed: () {
                    setState(
                      () {
                        // Verifica se todos os filtrados já estão selecionados
                        final todosSelecionados = usuariosFiltrados.every(
                            (usuario) =>
                                usuariosSelecionados.contains(usuario));

                        if (todosSelecionados) {
                          usuariosSelecionados.removeWhere(
                            (usuario) => usuariosFiltrados.contains(usuario),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              duration: Duration(milliseconds: 1500),
                              content: Text("Seleção limpa"),
                            ),
                          );
                        } else {
                          usuariosSelecionados
                            ..removeWhere((u) => usuariosFiltrados.contains(u))
                            ..addAll(usuariosFiltrados);

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.green,
                              duration: Duration(milliseconds: 1500),
                              content: Text(
                                "Todos os usuários filtrados foram selecionados",
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },
                  child: const Text(
                    "TODOS",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor: Colors.green),
                  onPressed: () async {
                    if (usuariosSelecionados.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.red,
                          content: Text("Nenhum usuário selecionado"),
                        ),
                      );
                      return;
                    }
                    List<String?> nomes = usuariosSelecionados
                        .map((usuario) => usuario.usuario)
                        .toList();

                    List<int?> ids = usuariosSelecionados
                        .map((usuario) => usuario.id)
                        .toList();

                    List<String?> tipo = usuariosSelecionados
                        .map((usuario) => usuario.flgTipo)
                        .toList();
                    dev.log("$ids");
                    // dev.log("$nomes");
                    dev.log("$tipo");
                    final resultado = await pageController.popUpTransferir(
                      context,
                      ids,
                      nomes,
                    );
                    dev.log("bool: $resultado");

                    if (resultado == true) {
                      setState(() {
                        usuariosSelecionados.clear();
                        carregaUsuarios();
                      });
                    }
                  },
                  child: const Text(
                    "CRÉDITOS",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: usuariosFiltrados.length,
                itemBuilder: (context, index) {
                  final usuario = usuariosFiltrados[index];
                  final isSelecionado = usuariosSelecionados.contains(usuario);
                  return Column(
                    children: [
                      const Divider(
                        height: 0,
                      ),
                      ListTile(
                        leading: const Icon(Icons.account_circle),
                        title: Text(usuario.usuario ?? 'Nome indisponível'),
                        subtitle:
                            Text(usuario.email ?? 'Telefone indisponível'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await pageController.popUpDelete(
                                    context, usuario);
                                setState(() {
                                  futureGetDados = pageController.getUsuarios();
                                });
                              },
                            ),
                            IconButton(
                              icon: Icon(
                                isSelecionado
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                                color:
                                    isSelecionado ? Colors.blue : Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isSelecionado) {
                                    usuariosSelecionados.remove(usuario);
                                  } else {
                                    usuariosSelecionados.add(usuario);
                                  }
                                });
                              },
                            ),
                          ],
                        ),
                        onTap: () async {
                          await pageController.editarUsuario(
                            context,
                            usuario,
                            isSmall: widget.responsive.isSmall,
                          );
                          setState(
                            () {
                              futureGetDados = pageController.getUsuarios();
                            },
                          );
                        },
                      ),
                      const Divider(
                        height: 0,
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

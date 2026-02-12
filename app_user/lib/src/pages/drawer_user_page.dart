// imports mantidos conforme seu original
import 'dart:convert';
import 'dart:developer' as dev;

import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/user_controller.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:wizmoney/src/pages/login_page.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/conta_usuario.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/enviar_wiz.dart';
import 'package:wizmoney/src/pages/subpages/historico_page.dart/historico_inicial.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usuario_module/usuario_module.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class DrawerUserPage extends StatefulWidget {
  const DrawerUserPage({super.key});

  @override
  State<DrawerUserPage> createState() => _DrawerUserPageState();
}  

class _DrawerUserPageState extends State<DrawerUserPage> {
  UserController userController = UserController(
    movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.urlMain),
    usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  );

  bool isPasswordVisible = true; // 👈 saldo começa visível por padrão

  @override
  void initState() {
    super.initState();
    _loadSaldoPreference(); // 👈 carregar preferência salva
    userController.listaPersonalizadaMov();
    dev.log("🌀 DrawerUserPage: initState - carregando movimentações");
  }

  Future<void> _loadSaldoPreference() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isPasswordVisible = prefs.getBool("saldoVisivel") ?? true;
    });
  }

  Future<void> _toggleSaldoVisibility() async {
    setState(() {
      isPasswordVisible = !isPasswordVisible;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("saldoVisivel", isPasswordVisible);
  }

  @override
  Widget build(BuildContext context) {
    dev.log("🌀 DrawerUserPage: iniciando build");

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const HomePage()),
              (route) => false,
            );
          },
        ),
        actions: [
          IconButton(
            icon: Icon(
              isPasswordVisible ? Icons.visibility : Icons.visibility_off,
              color: Colors.white, 
            ),
            onPressed: _toggleSaldoVisibility, // 👈 salvar e alternar
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: FutureBuilder<List<Usuario>>(
                future: userController.usuarioId(),
                builder: (context, snapshot) {
                  dev.log(
                      "🔍 FutureBuilder[Usuario] state: ${snapshot.connectionState}");

                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    dev.log("❌ Erro ao carregar usuário: ${snapshot.error}");
                    print("ERRO BRUTO: ${snapshot.error}");

                    try {
                      final errorString = snapshot.error.toString();
                      final Map<String, dynamic> erroJson =
                          jsonDecode(errorString);
                      return _erroDetalhado(erroJson);
                    } catch (e) {
                      dev.log("⚠️ Falha ao decodificar erro JSON: $e");
                      return _erroInesperado(snapshot.error.toString());
                    }
                  } else if (!snapshot.hasData) {
                    dev.log("⚠️ Nenhum dado retornado no usuário");
                    return const Text('Nenhum dado retornado');
                  } else if (snapshot.data!.isEmpty) {
                    dev.log("⚠️ Lista de usuários retornada está vazia");
                    return const Text('Lista retornada está vazia');
                  }

                  final usuario = snapshot.data!.first;
                  dev.log("✅ Usuário carregado: ${usuario.usuario}");

                  return Column(
                    children: [
                      Text("Seja Bem-Vindo ",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).secondaryHeaderColor)),
                      Text("${usuario.usuario}",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).secondaryHeaderColor)),
                      const SizedBox(height: 14),
                      _buildSaldoCard(context, usuario),
                      const SizedBox(height: 25),
                      _buildMovimentoHeader(context),
                      _buildListaMovimentos(context),
                      _buildLogoutAndDeleteButtons(context),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _erroDetalhado(Map<String, dynamic> erroJson) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Erro ao carregar usuário:',
            style: TextStyle(
                fontSize: 18,
                color: Colors.red[800],
                fontWeight: FontWeight.bold)),
        if (erroJson['mensagem'] != null)
          Text("Mensagem: ${erroJson['mensagem']}",
              style: const TextStyle(color: Colors.red)),
        if (erroJson['erro'] != null)
          Text("Erro: ${erroJson['erro']}",
              style: const TextStyle(color: Colors.red)),
        if (erroJson['arquivo'] != null)
          Text("Arquivo: ${erroJson['arquivo']}",
              style: const TextStyle(color: Colors.red)),
        if (erroJson['linha'] != null)
          Text("Linha: ${erroJson['linha']}",
              style: const TextStyle(color: Colors.red)),
      ],
    );
  }

  Widget _erroInesperado(String mensagem) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Erro inesperado:',
            style: TextStyle(
                fontSize: 18,
                color: Colors.red[800],
                fontWeight: FontWeight.bold)),
        Text(mensagem, style: const TextStyle(color: Colors.red)),
      ],
    );
  }

  Widget _buildSaldoCard(BuildContext context, Usuario usuario) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(60, 169, 169, 169),
      ),
      child: Column(
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.57,
            height: MediaQuery.of(context).size.height * 0.05,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(20)),
              color: Color.fromARGB(60, 169, 169, 169),
              boxShadow: [
                BoxShadow(
                    color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
              ],
            ),
            child: Center(
              child: Text("Total disponível",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).secondaryHeaderColor)),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isPasswordVisible
                    ? userController.formatarCreditos(usuario.creditos!)
                    : "WZ ****",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).secondaryHeaderColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Divider(
            color: Theme.of(context).secondaryHeaderColor,
            thickness: 1,
            indent: 20,
            endIndent: 20,
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconWithTextButton(
                icon: Icons.send,
                text: "Transferir",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          EnviarWiz(valorUsuario: usuario.creditos!),
                    ),
                  );
                },
              ),
              const SizedBox(width: 20),
              IconWithTextButton(
                icon: Icons.edit,
                text: "Conta",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ContaUsuario(usuario: usuario),
                    ),
                  );
                },
              ),
              const SizedBox(width: 20),
              IconWithTextButton(
                icon: Icons.history,
                text: "Histórico",
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HistoricoPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMovimentoHeader(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.85,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Últimos 5 Movimentos",
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Theme.of(context).secondaryHeaderColor)),
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Informações'),
                  content: const Text(
                      'Para visualizar todas as movimentações, clique no botão "Histórico".'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Fechar'),
                    ),
                  ],
                ),
              );
            },
            icon: Icon(Icons.info_outline_rounded,
                color: Theme.of(context).secondaryHeaderColor),
          ),
        ],
      ),
    );
  }

  Widget _buildListaMovimentos(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.3,
      width: MediaQuery.of(context).size.width * 0.9,
      child: FutureBuilder<List<Movimento>>(
        future: userController.listaPersonalizadaMov(),
        builder: (context, snapshot) {
          dev.log(
              "📦 FutureBuilder[Movimento] - state: ${snapshot.connectionState}");

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            dev.log("❌ Erro em lista de movimentos: ${snapshot.error}");
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            dev.log("⚠️ Nenhum movimento retornado");
            return const Center(child: Text('Nenhum dado encontrado.'));
          }

          final movimentos = snapshot.data!.take(5).toList();
          dev.log("✅ Últimos movimentos carregados: ${movimentos.length}");

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: movimentos.length,
            itemBuilder: (context, index) {
              final movimento = movimentos[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.14,
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(60, 169, 169, 169),
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(0, 2)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              movimento.tipo == "Enviado"
                                  ? "Transferência enviada"
                                  : "Transferência recebida",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).secondaryHeaderColor,
                              ),
                            ),
                            Text(
                              movimento.nomeOrigem ?? "Nome não disponível",
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context).secondaryHeaderColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              userController
                                  .formatarDataHora(movimento.dataMovimento!),
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context).secondaryHeaderColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Icon(
                            movimento.tipo == "Enviado"
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            color: movimento.tipo == "Enviado"
                                ? Colors.red
                                : Colors.green,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isPasswordVisible
                                ? userController
                                    .formatarValor(movimento.valorP!)
                                : "WZ ****",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: movimento.tipo == "Enviado"
                                  ? Colors.red
                                  : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// ✅ Botões Deslogar e Excluir Conta
  Widget _buildLogoutAndDeleteButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () async {
                final pref = await SharedPreferences.getInstance();
                if (context.mounted) {
                  await pref.clear();
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              icon: const Icon(Icons.logout),
              label: const Text(
                "Deslogar",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () async {
                final confirmar = await _confirmarExclusao(context);
                if (confirmar == true) {
                  try {
                    await userController.excluirConta();
                    final pref = await SharedPreferences.getInstance();
                    await pref.clear();
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginPage()),
                        (_) => false,
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Erro ao excluir conta: $e'),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
              ),
              icon: const Icon(Icons.delete_forever),
              label: const Text(
                "Excluir Conta",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirmarExclusao(BuildContext context) async {
    final resultado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir conta?'),
        content: const Text(
          'Tem certeza que deseja excluir? Essa é uma ação que não pode ser desfeita.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(true), 
            child: const Text('Confirmar'),
          ),
        ],
      ),
    );
    return resultado ?? false;
  }
}

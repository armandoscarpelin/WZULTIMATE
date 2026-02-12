import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/drawerUser_controller.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page.dart';
import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';

class ContaUsuario extends StatefulWidget {
  final Usuario usuario;
  const ContaUsuario({super.key, required this.usuario});

  @override
  State<ContaUsuario> createState() => _ContaUsuarioState();
}

class _ContaUsuarioState extends State<ContaUsuario> {
  late Usuario usuario;

  DraweruserController drawereController = DraweruserController(
    userRepository: HttpUserRepository(
      baseUrl: Urls.urlMain,
    ),
    usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
    parceiroRepository: HttpParceiroRepository(url: Urls.urlMain),
  );

  @override
  void initState() {
    super.initState();
    usuario = widget.usuario;
    // final funcParceiro = drawereController.parceiroUsuario(widget.usuario.id!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Minha Conta'),
        leading: IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const DrawerUserPage()),
              (route) => false,
            );
          },
          icon: const Icon(Icons.close),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Informações do Usuário',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                drawereController.infoTile(
                  Icons.person,
                  'Usuário',
                  usuario.usuario,
                  context,
                  (value) {
                    setState(() => usuario.usuario = value);
                  },
                ),
                _divider(),
                drawereController.infoTile(
                    Icons.credit_card,
                    'CPF',
                    drawereController.formataCPF(usuario.cpf!),
                    context, (value) {
                  setState(() => usuario.cpf = value);
                  drawereController.atualizarUsuarios(usuario);
                }),
                _divider(),
                drawereController.infoTile(
                    Icons.email, 'Email', usuario.email, context, (value) {
                  setState(() => usuario.email = value);
                  drawereController.atualizarUsuarios(usuario);
                }),
                _divider(),
                drawereController.infoTile(
                    Icons.phone,
                    'Telefone',
                    drawereController.formataTelefone(usuario.telefone),
                    context, (value) {
                  setState(() => usuario.telefone = value);
                  drawereController.atualizarUsuarios(usuario);
                }),
                _divider(),
                drawereController.infoTile(
                    Icons.lock, 'Senha', usuario.senha, context, (value) {
                  setState(() => usuario.senha = value);
                  drawereController.atualizarUsuarios(usuario);
                }),
                _divider(),
                drawereController.infoTile(
                    Icons.account_circle,
                    'Tipo',
                    drawereController.tipoUsuario(usuario.flgTipo),
                    context,
                    null,
                    enabled: false),
                if (usuario.flgTipo == 'P') buildParceiroSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 16, thickness: 1);

  Widget buildParceiroSection() {
    return FutureBuilder<List<Parceiro>>(
      future: drawereController.parceiroUsuario(widget.usuario.id!),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError ||
            !snapshot.hasData ||
            snapshot.data!.isEmpty) {
          return const Text('Parceiro não encontrado');
        }
        final parceiro = snapshot.data!.first;
        return Container(
          constraints: const BoxConstraints(maxWidth: 600),
          padding: const EdgeInsets.only(top: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Informações do Parceiro',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              drawereController.infoTile(
                Icons.business,
                'Nome da Empresa',
                parceiro.nome ?? 'Não informado',
                context,
                (value) {
                  setState(() => parceiro.nome = value);
                  drawereController.atualizarParceiro(parceiro);
                },
              ),
              _divider(),
              drawereController.infoTile(
                Icons.domain,
                'telefone',
                drawereController.formataTelefone(parceiro.telefone),
                context,
                (value) {
                  setState(() => parceiro.telefone = value);
                  drawereController.atualizarParceiro(parceiro);
                },
              ),
              _divider(),
              drawereController.infoTile(
                Icons.monetization_on,
                'Desconto',
                parceiro.desconto.toString(),
                context,
                (value) {
                  // parceiro.desconto!.toDouble();
                  setState(() => parceiro.desconto = double.tryParse(value));
                  drawereController.atualizarParceiro(parceiro);
                },
              ),
              _divider(),
              drawereController.infoTile(
                Icons.location_on,
                'Endereço',
                parceiro.endereco ?? 'Não informado',
                context,
                (value) {
                  setState(() => parceiro.endereco = value);
                  drawereController.atualizarParceiro(parceiro);
                },
              ),
              _divider(),
              drawereController.infoTile(
                Icons.comment_sharp,
                'Sobre',
                parceiro.observacao ?? 'Não informado',
                context,
                (value) {
                  setState(() => parceiro.observacao = value);
                  drawereController.atualizarParceiro(parceiro);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

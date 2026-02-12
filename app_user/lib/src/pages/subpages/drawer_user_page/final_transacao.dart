import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/drawerUser_controller.dart';
import 'package:wizmoney/src/controlles/interna_parceiros_controller.dart';
import 'package:wizmoney/src/pages/subpages/drawer_user_page/encontra_usuario.dart';
import 'package:flutter/material.dart';
import 'package:movimentacao_module/movimentacao_module.dart';
import 'package:parceiro_module/parceiro_module.dart';
import 'package:usuario_module/usuario_module.dart';

class FinalTransacao extends StatefulWidget {
  final Usuario usuario;
  final double valor;
  const FinalTransacao({super.key, required this.usuario, required this.valor});

  @override
  State<FinalTransacao> createState() => _FinalTransacaoState();
}

TextEditingController obsControler = TextEditingController();

DraweruserController drawereController = DraweruserController(
  userRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  usuarioRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  parceiroRepository: HttpParceiroRepository(url: Urls.urlMain),
);

InternaParceirosController pageController = InternaParceirosController(
  movimentacaoRepository: HttpMovimentacaoRepository(url: Urls.urlMain),
);

class _FinalTransacaoState extends State<FinalTransacao> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => EncontraUsuario(
                  valor: widget.valor,
                  valorUsuario: "",
                ),
              ),
              (route) => false,
            );
          },
          icon: const Icon(Icons.close),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // centraliza verticalmente
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Transferindo",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "WZ ${widget.valor.toStringAsFixed(2).replaceAll('.', ',')}",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 16),
                Text.rich(
                  TextSpan(
                    text: "Para ",
                    style: const TextStyle(fontSize: 20),
                    children: [
                      TextSpan(
                        text: widget.usuario.usuario ?? "Usuário sem nome",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: FractionallySizedBox(
                    widthFactor: 0.9,
                    child: TextField(
                      controller: obsControler,
                      decoration: const InputDecoration(
                        labelText: "Escreva uma mensagem...",
                        border: UnderlineInputBorder(),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.black87),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "CPF: ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      drawereController
                          .mascararCPF(widget.usuario.cpf ?? 'sem CPF'),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                Center(
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                      color: Theme.of(context).appBarTheme.backgroundColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: TextButton(
                      onPressed: () {
                        Movimento novoMovimento = Movimento(
                          idDestino: widget.usuario.id,
                          tipoDestino: widget.usuario.flgTipo,
                          valor: widget.valor,
                          observacao: obsControler.text,
                        );
                        pageController.popUpConfirma(
                          novoMovimento,
                          context,
                          widget.usuario.usuario!,
                          widget.valor,
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text(
                          "Transferir",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

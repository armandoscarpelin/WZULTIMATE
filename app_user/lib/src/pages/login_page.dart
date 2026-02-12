import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/login_controller.dart';
import 'package:wizmoney/src/pages/cadastro_page.dart';
import 'package:wizmoney/src/pages/recuperarsenha.dart'; // Importação da nova tela
import 'package:auth_module/auth_module.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginController loginController = LoginController(
    authRepository: HttpAuthReposytory(baseUrl: Urls.urlMain),
  );
  TextEditingController textEditingControllerUsuario = TextEditingController();
  TextEditingController textEditingControllerSenha = TextEditingController();
  ValueNotifier<String> textFieldSenhaValue = ValueNotifier("");

  @override
  void dispose() {
    textEditingControllerUsuario.dispose();
    textEditingControllerSenha.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 500,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "WIZMONEY",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BvxTextField(
                    height: 70,
                    controller: textEditingControllerUsuario,
                    labelWidget: const Text("USER"),
                    maxLines: null,
                    expands: false,
                  ),
                  const SizedBox(height: 15),
                  BvxTextField(
                    height: 70,
                    labelWidget: const Text("PASSWORD"),
                    expands: false,
                    maxLines: 1,
                    obscureText: true,
                    controller: textEditingControllerSenha,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CadastroPage(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 55),
                            backgroundColor:
                                const Color.fromARGB(255, 99, 99, 99),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                            shadowColor:
                                const Color.fromARGB(255, 139, 139, 139),
                            elevation: 5,
                          ),
                          child: const Text(
                            "CADASTRO",
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => loginController.login(
                            context,
                            textEditingControllerUsuario.text,
                            textEditingControllerSenha.text,
                          ),
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 55),
                            backgroundColor: Colors.blue[800],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 32,
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(17),
                            ),
                            shadowColor: Colors.blueAccent,
                            elevation: 5,
                          ),
                          child: const Text(
                            "LOGIN",
                            maxLines: 1,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RecuperarSenhaPage(
          baseUrl: Urls.urlMain,
        ),
      ),
    );
  },
  style: ButtonStyle(
    foregroundColor: WidgetStateProperty.resolveWith<Color>(
      (states) {
        if (states.contains(WidgetState.hovered)) {
          return Colors.blue;
        }
        return Colors.grey[700]!;
      },
    ),
    overlayColor: WidgetStateProperty.all(Colors.transparent),
    padding: WidgetStateProperty.all(EdgeInsets.zero),
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  ),
  child: const Text(
    "Esqueceu a sua senha?",
    style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      decoration: TextDecoration.underline,
    ),
  ),
),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

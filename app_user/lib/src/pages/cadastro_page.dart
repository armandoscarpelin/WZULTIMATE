import 'package:wizmoney/src/config/urls.dart';
import 'package:wizmoney/src/controlles/cadastro_controller.dart';
import 'package:wizmoney/src/pages/login_page.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'dart:developer' as dev;
import 'package:usuario_module/usuario_module.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final _formKey = GlobalKey<FormState>();
  final CadastroController cadastroController = CadastroController(
    userRepository: HttpUserRepository(baseUrl: Urls.urlMain),
  );

  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cpfController = TextEditingController();

  bool checkBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 500),
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 5),
                  const Text(
                    "CADASTRO",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 22),

                  // USERNAME
                  TextFormField(
                    controller: userController,
                    decoration: InputDecoration(
                      labelText: 'USERNAME',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe um usuário';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // PASSWORD
                  TextFormField(
                    controller: passController,
                    decoration: InputDecoration(
                      labelText: 'PASSWORD',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe uma senha';
                      }
                      if (value.trim().length <= 3) {
                        return 'A senha deve conter no mínimo 4 caracteres';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // EMAIL
                  TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'EMAIL',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe o e-mail';
                      } else if (!cadastroController.validarEmail(value)) {
                        return 'E-mail inválido';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),

                  // CPF (CHAVE DE TRANSFERÊNCIA)
                  TextFormField(
                    controller: cpfController,
                    decoration: InputDecoration(
                      labelText: 'CHAVE DE TRANSFERÊNCIA',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                    maxLength: 11,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe a chave de transferência';
                      } else if (!cadastroController.validarCPF(value)) {
                        return 'Chave inválida';
                      }
                      return null;
                    },
                  ),

                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      '* Solicite a chave à escola, ela deve conter 11 dígitos numéricos',
                      style: TextStyle(fontSize: 12, color: Colors.redAccent),
                    ),
                  ),

                  // TERMOS E CONDIÇÕES
                  FormField<bool>(
                    initialValue: checkBox,
                    validator: (value) {
                      if (value != true) {
                        return 'Você precisa aceitar os termos e condições';
                      }
                      return null;
                    },
                    builder: (FormFieldState<bool> state) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: state.value,
                                onChanged: (value) {
                                  state.didChange(value);
                                },
                              ),
                              RichText(
                                text: TextSpan(
                                  children: [
                                    const TextSpan(
                                      text: 'Concordo com os ',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'termos & condições',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.blue,
                                        decoration: TextDecoration.underline,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          cadastroController
                                              .showTermoDeAceiteDialog(context);
                                        },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          if (state.hasError)
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Text(
                                state.errorText!,
                                style: TextStyle(
                                  color: Colors.red[700],
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // BOTÕES
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        child: const Text('cancelar'),
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                            (route) => false,
                          );
                        },
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo[900],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('CADASTRAR'),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            dev.log('✅ Validação bem-sucedida');

                            Usuario novo = Usuario(
                              usuario: userController.text.trim(),
                              senha: passController.text.trim(),
                              email: emailController.text.trim(),
                              cpf: cpfController.text
                                  .replaceAll(RegExp(r'\D'), ''),
                              telefone: '', // campo oculto, mas enviado
                              flgTipo: "U",
                              creditos: '100',
                            );

                            bool sucesso =
                                await cadastroController.novoUsuario(novo);

                            if (sucesso) {
                              if (!mounted) return;
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text("Sucesso"),
                                  content: const Text(
                                      "Usuário cadastrado com sucesso."),
                                  actions: [
                                    TextButton(
                                      child: const Text("OK"),
                                      onPressed: () {
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => const LoginPage(),
                                          ),
                                          (route) => false,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            } else {
                              if (!mounted) return;
                              showDialog(
                                context: context,
                                builder: (_) => const AlertDialog(
                                  title: Text("Erro"),
                                  content: Text(
                                      "Erro ao cadastrar o usuário. Tente novamente."),
                                ),
                              );
                            }
                          } else {
                            dev.log('⚠️ Formulário inválido');
                          }
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

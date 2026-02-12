import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/controllers/login_controller.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';
// import 'dart:developer' as dev;

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  LoginController loginController = LoginController(
    authRepository: HttpAuthReposytory(
      baseUrl: Urls.mainUrl,
    ),
  );
  TextEditingController userController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                BvxTextField(
                  controller: userController,
                  labelText: "user",
                ),
                const SizedBox(
                  height: 15,
                ),
                BvxTextField(
                  controller: passwordController,
                  labelText: "password",
                  obscureText: true,
                  obscuringCharacter: "*",
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    BvxTextButton(
                      onPressed: () {},
                      child: const Text("cadastrar"),
                    ),
                    BvxTextButton(
                      onPressed: () {
                        
                        loginController.login(
                          context,
                          userController.text,
                          passwordController.text,
                        );
                      },
                      child: const Text("login"),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

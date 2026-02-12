import 'package:wizmoney/src/config/base_data.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:wizmoney/src/pages/login_page.dart';
import 'package:dependency_module/dependency_module.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _verificarSeJaLogou();
  }

  void _verificarSeJaLogou() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    if (token != null && token.isNotEmpty) {
      // Se quiser, já carrega os dados na BaseData aqui
      BaseData.user = prefs.getString("user") ?? "";
      BaseData.tipo = prefs.getString("flg_tipo") ?? "";
      BaseData.creditos = prefs.getString("creditos") ?? "";
      BaseData.id = prefs.getInt("id") ?? 0;

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
      }
    } else {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

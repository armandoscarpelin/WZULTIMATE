import 'package:app_adm/src/config/urls.dart';
import 'package:app_adm/src/pages/home_page.dart';
import 'package:app_adm/src/pages/login_page.dart';
import 'package:dependency_module/dependency_module.dart';

import 'package:flutter/material.dart';

class AppController {
  Future<Widget> verificaCache() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (prefs.getString("url") != null && prefs.getString("token") != null) {
      Urls.poloUrl = prefs.getString("url")!;
      return const HomePage();
    }

    return const LoginPage();
  }
}

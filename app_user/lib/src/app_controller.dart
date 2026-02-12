import 'package:wizmoney/src/config/base_data.dart';
import 'package:wizmoney/src/pages/home_page.dart';
import 'package:wizmoney/src/pages/login_page.dart';
import 'package:dependency_module/dependency_module.dart';
import 'dart:developer' as dev;

import 'package:flutter/material.dart';

class AppController {
  Future<Widget> verificaCache() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (prefs.getString("token") != null) {
      BaseData.user = prefs.getString("user");
      return const HomePage();
    }
    dev.log("aqui");

    return const LoginPage();
  }
}

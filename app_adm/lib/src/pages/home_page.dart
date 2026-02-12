import 'package:app_adm/src/pages/RelatoriosPage.dart';
import 'package:app_adm/src/pages/categoria_page.dart';
import 'package:app_adm/src/pages/parceiros_page.dart';
import 'package:app_adm/src/pages/users_page.dart';
import 'package:app_adm/src/widgets/drawer_app.dart';
import 'package:flutter/material.dart';
import 'package:wizinho_design_system/wizinho_design_system.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ResponsiveSystem responsive;

  PageController pageController = PageController();

  @override
  void initState() {
    responsive = ResponsiveSystem(context: context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Administração"),
        centerTitle: true,
      ),
      drawer: responsive.isSmall
          ? DrawerApp(
              jumpToPage: pageController.jumpToPage,
              isSmall: responsive.isSmall,
            )
          : null,
      body: Row(
        children: [
          if (!responsive.isSmall)
            DrawerApp(
              jumpToPage: pageController.jumpToPage,
              isSmall: responsive.isSmall,
            ),
          Expanded(
            child: PageView(
              controller: pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                UsersPage(
                  responsive: responsive,
                ),
                ParceirosPage(
                  responsive: responsive,
                ),
                RelatoriosPage(
                  responsive: responsive,
                ),
                CategoriaPage(
                  responsive: responsive,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class DrawerApp extends StatefulWidget {
  final bool isSmall;
  final void Function(int page) jumpToPage;
  const DrawerApp({super.key, required this.isSmall, required this.jumpToPage});

  @override
  State<DrawerApp> createState() => _DrawerAppState();
}

class _DrawerAppState extends State<DrawerApp> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(children: [
        Center(
          child: Column(
            children: [
              ListTile(
                onTap: () {
                  widget.jumpToPage(0);
                  if (widget.isSmall) {
                    Navigator.pop(context);
                  }
                },
                leading: const Icon(Icons.account_circle),
                title: const Text("Usuário"),
              ),
              ListTile(
                onTap: () {
                  widget.jumpToPage(1);
                  if (widget.isSmall) {
                    Navigator.pop(context);
                  }
                },
                leading: const Icon(Icons.business),
                title: const Text("Parceiros"),
              ),
              ListTile(
                onTap: () {
                  widget.jumpToPage(2);
                  if (widget.isSmall) {
                    Navigator.pop(context);
                  }
                },
                leading: const Icon(Icons.bar_chart),
                title: const Text("Relatórios"),
              ),
              ListTile(
                onTap: () {
                  widget.jumpToPage(3);
                  if (widget.isSmall) {
                    Navigator.pop(context);
                  }
                },
                leading: const Icon(Icons.category),
                title: const Text("Categorias"),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

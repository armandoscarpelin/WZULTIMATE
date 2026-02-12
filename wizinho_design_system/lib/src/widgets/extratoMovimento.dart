import 'package:flutter/material.dart';

class Extratomovimento extends StatefulWidget {
  const Extratomovimento({super.key});

  @override
  State<Extratomovimento> createState() => _ExtratomovimentoState();
}

class _ExtratomovimentoState extends State<Extratomovimento> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.85,
      height: 75,
      decoration: BoxDecoration(
        color:
            const Color.fromARGB(60, 169, 169, 169), // Cinza quase transparente
        borderRadius: BorderRadius.circular(12), // Bordas arredondadas
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 2), // Sombra suave para efeito 3D
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "nome",
                  style: TextStyle(
                    color: Theme.of(context).secondaryHeaderColor,
                  ),
                ),
                Text(
                  "data",
                  style: TextStyle(
                    color: Theme.of(context).secondaryHeaderColor,
                  ),
                ),
              ],
            ),
            Text(
              "R\$ 777",
              style: TextStyle(
                color: Theme.of(context).secondaryHeaderColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

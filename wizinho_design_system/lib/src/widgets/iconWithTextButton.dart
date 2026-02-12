// ignore: file_names
import 'package:flutter/material.dart';

class IconWithTextButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onPressed;

  const IconWithTextButton({
    required this.icon,
    required this.text,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Container que envolve apenas o ícone
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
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
          child: IconButton(
            onPressed: onPressed,
            icon: Icon(
              icon,
              color: Theme.of(context).secondaryHeaderColor, // Cor do ícone
            ),
            iconSize: 22,
          ),
        ),
        // Texto fora do Container
        Text(
          text,
          style: TextStyle(
            fontSize: 12, // Tamanho da fonte ajustado
            color: Theme.of(context).secondaryHeaderColor, 
          ),
        ),
      ],
    );
  }
}

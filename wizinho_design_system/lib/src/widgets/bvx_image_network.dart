import 'package:flutter/material.dart';

class BvxImageNetwork extends StatelessWidget {
  final String src;
  final double? height;
    final BoxFit? fit; // Novo parâmetro opcional

  const BvxImageNetwork({
    super.key,
    required this.src,
    this.height,
        this.fit, // Adiciona o parâmetro

  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      height: height,
      src,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        } else {
          return const CircularProgressIndicator();
        }
      },
      errorBuilder: (context, error, stackTrace) {
        return const SizedBox(
          height: 100,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.warning),
                Text(
                  "Erro ao carregar \n imagem",
                  textAlign: TextAlign.center,
                  
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

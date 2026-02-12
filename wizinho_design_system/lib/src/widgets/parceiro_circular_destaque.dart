import 'package:flutter/material.dart';
import 'package:parceiro_module/parceiro_module.dart';

class ParceiroCircularDestaque extends StatelessWidget {
  final Parceiro parceiro;
  final void Function()? onTap;
  const ParceiroCircularDestaque(
      {super.key, required this.parceiro, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 87,
            width: 87,
            margin: const EdgeInsets.symmetric(
              horizontal: 6,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(
                Radius.circular(50),
              ),
              // Remover ou tornar a borda transparente
              border: Border.all(color: Colors.transparent),
              color: Colors.white, // Cor de fundo
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 0, 0, 0)
                      // ignore: deprecated_member_use
                      .withOpacity(0.2), // Cor da sombra
                  spreadRadius: 2, // Expande a sombra
                  blurRadius: 8, // Aumenta a suavidade da sombra
                  offset: const Offset(0, 4), // Sombra para baixo
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.network(
                  parceiro.logo ??
                      "https://logowik.com/content/uploads/images/subway-20028043.logowik.com.webp",
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return const CircularProgressIndicator();
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 80,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.warning),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Column(
            children: [
              Text(
                // Verificando se a string tem mais de 15 caracteres
                "${parceiro.nome!.length > 9 ? '${parceiro.nome!.substring(0, 8)}..' : parceiro.nome}",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white // Para contraste em modo escuro
                          : Colors.black87, // Preto mais suave para clareza
                    ),
              ),
              Text(
                "${parceiro.desconto!.toStringAsFixed(0)}%",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white // Para contraste em modo escuro
                          : Colors.black87, // Preto mais suave para clareza
                    ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

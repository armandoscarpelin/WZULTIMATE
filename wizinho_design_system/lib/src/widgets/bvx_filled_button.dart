import 'package:flutter/material.dart';

class BvxFilledButton extends StatelessWidget {
  final double? height;
  final double? width;
  final double? radius;
  final void Function()? onPressed;
  final Widget? child;
  final Color? backgroundColor;
  final Color? foregroundColor; // Cor do texto
  final double? elevation;
  final EdgeInsetsGeometry? margin;

  const BvxFilledButton({
    super.key,
    this.height,
    this.width,
    this.onPressed,
    this.child,
    this.radius,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      height: height,
      width: width,
      child: FilledButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(
              Theme.of(context).brightness == Brightness.dark
                  ? (backgroundColor ??
                      const Color.fromARGB(
                          255, 255, 255, 255)) // Cor para o tema escuro
                  : (backgroundColor ??
                      const Color.fromARGB(
                          255, 2, 17, 59)) // Cor para o tema claro
              ),
          foregroundColor: WidgetStateProperty.all(
              Theme.of(context).brightness == Brightness.dark
                  ? (foregroundColor ??
                      const Color.fromARGB(
                          255, 141, 141, 141)) // Cor do texto no tema escuro
                  : (foregroundColor ??
                      const Color.fromARGB(
                          255, 255, 255, 255)) // Cor do texto no tema claro
              ),
          elevation:
              WidgetStateProperty.all(elevation ?? 2.0), // Elevação do botão
          shape: radius != null
              ? WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius!),
                  ),
                )
              : null, // Bordas arredondadas se necessário
        ),
        child: child,
      ),
    );
  }
}

// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedCoupon extends StatefulWidget {
  final double desconto;
  // final VoidCallback onTap;
  final Widget page;
  // final Future<double?> Function(BuildContext) mostrarPopup;
  final Widget telaDestino; // Nova propriedade para passar a tela destino

  const AnimatedCoupon({
    required this.desconto,
    // required this.onTap,
    required this.page,
    // required this.mostrarPopup,
    required this.telaDestino, // Recebe a tela de destino como parâmetro
    super.key,
  });

  @override
  _AnimatedCouponState createState() => _AnimatedCouponState();
}

class _AnimatedCouponState extends State<AnimatedCoupon> {
  bool isUsed = false;

  @override
  Widget build(BuildContext context) {
    double larguraMaxima = MediaQuery.of(context).size.width * 0.8;
    double alturaFixa = 120;

    return GestureDetector(
      onTap: () async {
        // if (!isUsed) {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => widget.telaDestino),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: larguraMaxima,
        height: alturaFixa,
        decoration: BoxDecoration(
          color: isUsed ? const Color.fromARGB(0, 153, 144, 143) : Colors.amber,
          borderRadius: BorderRadius.circular(20),
        ),
        child: CustomPaint(
          painter: CouponBorderPainter(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isUsed
                        ? "Transferido!"
                        : " ${widget.desconto.toStringAsFixed(0)}%",
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  if (isUsed != true)
                    Text(
                      " FREE",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    
                ],
              ),
              if (isUsed)
                Text(
                  "Obrigado por utilizar!",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
            ],
          ),
        ),
      )
          .animate()
          .fadeIn(duration: 600.ms)
          .scale(delay: 200.ms, duration: 500.ms)
          .shake(delay: 1.seconds, duration: 500.ms, hz: 3),
    );
  }

  // void _showCupomJaUtilizadoDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: const Text('Cupom já utilizado'),
  //         content: const Text('Este cupom já foi utilizado.'),
  //         actions: [
  //           TextButton(
  //             child: const Text('OK'),
  //             onPressed: () {
  //               Navigator.pop(context);
  //               Navigator.pop(context, true);
  //             },
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}

class CouponBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    double dashWidth = 10;
    double dashSpace = 5;
    double margin = 8;

    double startX = margin;
    while (startX < size.width - margin) {
      canvas.drawLine(
        Offset(startX, margin),
        Offset(startX + dashWidth, margin),
        paint,
      );
      startX += dashWidth + dashSpace;
    }

    startX = margin;
    while (startX < size.width - margin) {
      canvas.drawLine(
        Offset(startX, size.height - margin),
        Offset(startX + dashWidth, size.height - margin),
        paint,
      );
      startX += dashWidth + dashSpace;
    }

    double startY = margin;
    while (startY < size.height - margin) {
      canvas.drawLine(
        Offset(margin, startY),
        Offset(margin, startY + dashWidth),
        paint,
      );
      startY += dashWidth + dashSpace;
    }

    startY = margin;
    while (startY < size.height - margin) {
      canvas.drawLine(
        Offset(size.width - margin, startY),
        Offset(size.width - margin, startY + dashWidth),
        paint,
      );
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

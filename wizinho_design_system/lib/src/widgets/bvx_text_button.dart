import 'package:flutter/material.dart';

class BvxTextButton extends StatelessWidget {
  
  final double? height;
  final double? width;
  final double? radius;
  final void Function()? onPressed;
  final Widget child;
  final Color? backgroundColor;
  final double? elevation;

  const BvxTextButton({
    super.key, 
    required this.child, 
    this.height, 
    this.width, 
    this.onPressed, 
    this.radius, 
    this.backgroundColor, 
    this.elevation
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: TextButton(
      onPressed: onPressed, 
      style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(backgroundColor),
      elevation: WidgetStatePropertyAll(elevation),
      shape: radius != null ? WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radius!),
            ),
          ): null,
        ),
      child: child,
      ),
    );
  }
}
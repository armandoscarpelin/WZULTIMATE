import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BvxTextField extends StatefulWidget {
  final TextEditingController? controller;
  final InputDecoration? decoration;
  final TextInputType? keyboardType;
  final double radius;
  final Widget? labelWidget;
  final bool obscureText;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final String? labelText;
  final TextStyle? style;
  final double? width;
  final Widget? suffixIcon;

  final double? height;
  final TextAlign? textAlign;
  final TextAlignVertical? textAlignVertical;
  final int? maxLines;
  final bool expands;
  final bool? enabled;
  final String obscuringCharacter;

  const BvxTextField({
    super.key,
    this.width,
    this.height,
    this.decoration,
    this.controller,
    this.keyboardType,
    this.radius = 10,
    this.labelWidget,
    this.suffixIcon,
    this.obscureText = false,
    this.onSubmitted,
    this.onChanged,
    this.inputFormatters,
    this.labelText,
    this.style,
    this.expands = false,
    this.maxLines = 1,
    this.textAlign,
    this.enabled,
    this.obscuringCharacter = '•',
    this.textAlignVertical,
  });

  @override
  // ignore: library_private_types_in_public_api
  _BvxTextFieldState createState() => _BvxTextFieldState();
}

class _BvxTextFieldState extends State<BvxTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    // abaixo estou verificando se textField sta sendo usado para uma senha, atraves do obscureText
    Widget? suffixIcon = widget.obscureText
        ? IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
            ),
            onPressed: _toggleVisibility,
          )
        : null;
    InputDecoration? defaultDecoration = InputDecoration(
      contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.radius),
        borderSide: BorderSide(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.radius),
        borderSide: BorderSide(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
        ),
      ),
      label: widget.labelWidget,
      labelStyle: TextStyle(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
      ),
      suffixIcon: suffixIcon,
    );

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: TextField(
        obscuringCharacter: widget.obscuringCharacter,
        controller: widget.controller,
        enabled: widget.enabled,
        maxLines: widget.maxLines,
        expands: widget.expands,
        decoration: widget.decoration ?? defaultDecoration,
        keyboardType: widget.keyboardType,
        obscureText: _obscureText,
        onSubmitted: widget.onSubmitted,
        onChanged: widget.onChanged,
        inputFormatters: widget.inputFormatters,
        textAlign: widget.textAlign ?? TextAlign.start,
        textAlignVertical: widget.textAlignVertical,
        style: widget.style?.copyWith(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white // Cor do texto no tema escuro
              : Colors.black, // Cor do texto no tema claro
        ),
      ),
    );
  }
}

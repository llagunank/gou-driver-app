import 'package:gou/constants/color.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable
class MyText extends StatelessWidget {
  // ignore: prefer_typing_uninitialized_variables
  var text, color, weight, align, decoration, fontFamily;
  double? size, height;
  double? paddingTop, paddingLeft, paddingRight, paddingBottom, letterSpacing;
  FontStyle? fontStyle;
  bool uppercase;
  bool clickable; // Nueva propiedad para indicar si el texto es clickeable

  // ignore: prefer_typing_uninitialized_variables
  var maxLines, overFlow;
  VoidCallback? onTap;
  VoidCallback? onPressed; // Nuevo callback para onPressed

  MyText({
    super.key,
    @required this.text,
    this.size,
    this.height,
    this.maxLines = 100,
    this.decoration = TextDecoration.none,
    this.color,
    this.letterSpacing,
    this.weight = FontWeight.w400,
    this.align,
    this.overFlow,
    this.fontFamily,
    this.paddingTop = 0,
    this.paddingRight = 0,
    this.paddingLeft = 0,
    this.paddingBottom = 0,
    this.onTap,
    this.onPressed, // Nuevo parámetro
    this.fontStyle,
    this.uppercase = false,
    this.clickable = false, // Por defecto no es clickeable
  });

  @override
  Widget build(BuildContext context) {
    final displayText = uppercase ? 
        text.toString().toUpperCase() : 
        text.toString();
    
    // Widget base de texto
    final textWidget = Text(
      displayText,
      style: TextStyle(
        fontSize: size ?? 14,
        color: color ?? kBlackColor2,
        fontWeight: weight ?? FontWeight.w400,
        decoration: decoration,
        fontFamily: fontFamily ?? GoogleFonts.dmSans().fontFamily,
        height: height,
        fontStyle: fontStyle,
        letterSpacing: letterSpacing ?? 0.4,
      ),
      textAlign: align,
      maxLines: maxLines,
      overflow: overFlow,
    );

    // Widget con padding
    final paddedWidget = Padding(
      padding: EdgeInsets.only(
        top: paddingTop!,
        left: paddingLeft!,
        right: paddingRight!,
        bottom: paddingBottom!,
      ),
      child: textWidget,
    );

    // Manejo de eventos
    if (clickable || onTap != null || onPressed != null) {
      return GestureDetector(
        onTap: onPressed ?? onTap, // Usa onPressed si existe, sino onTap
        child: paddedWidget,
      );
    } else {
      return paddedWidget;
    }
  }
}
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProText extends StatelessWidget {
  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final bool isTranslatable;

  const ProText(
    this.data, {
    Key? key,
    this.style,
    this.textAlign,
    this.isTranslatable = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      isTranslatable ? data.trim() : data,
      textAlign: textAlign,
      style: GoogleFonts.roboto(textStyle: style),
    );
  }
}

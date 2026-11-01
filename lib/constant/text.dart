
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SmallText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;

  const SmallText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
      ),
    );
  }
}

class MediumText extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final double letterSpacing;

  const MediumText({
    super.key,
    required this.text,
    required this.fontWeight,
    required this.fontSize,
    required this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.start,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: const Color(0xFF000000),
      ),
    );
  }
}

class DescriptionText extends StatelessWidget {
  final String text;
  final double fontSize;
  final double letterSpacing;
  final TextAlign textAlign;

  const DescriptionText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.letterSpacing,
    required this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: GoogleFonts.poppins(
        fontSize: fontSize,
        color: const Color(0xFF6B7280),
        letterSpacing: letterSpacing,//-0.48
      ),
    );
  }
}


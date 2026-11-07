import 'package:flutter/material.dart';

class Gradienttextfield extends StatelessWidget {
  final TextEditingController? controller;
  final double radius;
  final double height;
  final double width;
  final List<Color> colors;
  final String text;
  final Color fontColor;
  final double fontSize;
  final FontWeight fontWeight;

  const Gradienttextfield({
    super.key,
    this.controller,
    required this.radius,
    required this.height,
    required this.width,
    required this.colors,
    required this.text,
    required this.fontColor,
    required this.fontSize,
    required this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: TextField(
          controller: controller,
          style: TextStyle(
            color: fontColor,
            fontSize: fontSize,
            fontWeight: fontWeight,
          ),
          decoration: InputDecoration(
            hintText: text,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatefulWidget {
  final String hint;
  final String? labelText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;

  final bool obscureText;
  final bool isPassword;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;

  final int maxLines;
  final int? maxLength;
  final double borderRadius;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final Color fillColor;
  final Color textColor;
  final Color hintColor;

  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FocusNode? focusNode;

  const CustomTextField({
    super.key,
    required this.hint,
    this.labelText,
    this.validator,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.obscureText = false,
    this.isPassword = false,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.maxLines = 1,
    this.maxLength,
    this.borderRadius = 6,
    this.prefixIcon,
    this.suffixIcon,
    this.fillColor = const Color(0xFFF5FAF0),
    this.textColor = const Color(0xFF292929),
    this.hintColor = const Color(0xFF6B7280),
    this.onChanged,
    this.onTap,
    this.focusNode,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obscureText || widget.isPassword;
  }

  OutlineInputBorder _border({
    Color color = Colors.transparent,
    double width = 0,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,

      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,

      obscureText: _isObscure,
      maxLines: _isObscure ? 1 : widget.maxLines,
      maxLength: widget.maxLength,

      validator: widget.validator,
      onChanged: widget.onChanged,
      onTap: widget.onTap,

      readOnly: widget.readOnly,
      enabled: widget.enabled,
      autofocus: widget.autofocus,

      style: GoogleFonts.poppins(
        fontSize: 14,
        color: widget.textColor,
      ),

      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hint,

        labelStyle: GoogleFonts.poppins(
          fontSize: 14,
          color: widget.hintColor,
        ),

        hintStyle: GoogleFonts.poppins(
          fontSize: 14,
          color: widget.hintColor,
        ),

        errorStyle: GoogleFonts.poppins(
          fontSize: 11,
          color: Colors.red,
        ),

        filled: true,
        fillColor: widget.fillColor,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),

        prefixIcon: widget.prefixIcon,

        suffixIcon: widget.isPassword
            ? IconButton(
          onPressed: () {
            setState(() {
              _isObscure = !_isObscure;
            });
          },
          icon: Icon(
            _isObscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: widget.hintColor,
            size: 20,
          ),
        )
            : widget.suffixIcon,

        border: _border(),
        enabledBorder: _border(),
        focusedBorder: _border(
          color: const Color(0xFF84C000),
          width: 1,
        ),
        errorBorder: _border(
          color: Colors.red,
          width: 1,
        ),
        focusedErrorBorder: _border(
          color: Colors.red,
          width: 1,
        ),
        disabledBorder: _border(),
      ),
    );
  }
}

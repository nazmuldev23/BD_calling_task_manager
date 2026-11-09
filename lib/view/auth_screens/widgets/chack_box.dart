
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChackBox extends StatelessWidget {
  final String text;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ChackBox({
    super.key,
    required this.text,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 16,
          height: 16,
          child: Checkbox(
            value: value,
            activeColor: const Color(0xFF22C55E),
            side: const BorderSide(
              color: Color(0xFF22C55E),
              width: 1.2,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            onChanged: (newValue) {
              onChanged(newValue ?? false);
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF344054),
            ),
          ),
        ),
      ],
    );
  }
}

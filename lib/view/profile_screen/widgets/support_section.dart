import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../constant/colors.dart';

class SupportSection extends StatelessWidget {
  final String text;
  final bool showArrow;
  const SupportSection({
    super.key,
    required this.text,
    required this.showArrow
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 49,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF171923),
              ),
            ),

            const Spacer(),

            if (showArrow)
              const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      );
  }
}

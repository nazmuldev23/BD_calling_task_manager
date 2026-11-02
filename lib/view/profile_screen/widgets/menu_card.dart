import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/constant/colors.dart';

class MenuCard extends StatelessWidget {

  final String text;
  final VoidCallback onTap;
  final IconData icon;
  final bool showArrow;

  const MenuCard({
    super.key,
    required this.text,
    required this.onTap,
    required this.icon,
    required this.showArrow,

  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 49,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              spreadRadius: 1,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: AppColors.primaryColor),

            const SizedBox(width: 20),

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
                Icons.arrow_forward_ios,
                size: 15,
                color: AppColors.primaryColor,
              ),
          ],
        ),
      ),
    );
  }
}

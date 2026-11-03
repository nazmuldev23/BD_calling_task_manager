import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/terms_conditions_data.dart';


class TermsSection extends StatelessWidget {
  final TermsConditionsData data;

  const TermsSection({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2A2A2A),
            ),
          ),

          const SizedBox(height: 2),

          Text(
            data.description,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.7,
              color: const Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}
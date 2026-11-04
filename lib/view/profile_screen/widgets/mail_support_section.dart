import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/constant/colors.dart';

import '../../../constant/text.dart';

class MailSupportSection extends StatelessWidget {
  const MailSupportSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 15,
                    spreadRadius: 1,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.headset_mic_outlined,color: AppColors.primaryColor,size:38),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Mail Us: ',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              TextSpan(
                                text: 'support@taskmanagerapp.com',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 4),

                        MediumText(
                          text: 'Our help desk is available 24/7 to support your workflow.',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          letterSpacing: 0,
                        ),
                      ],
                    ),
                  )

                  ],
                ),
              ),
            );
  }
}

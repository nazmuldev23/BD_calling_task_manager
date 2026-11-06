import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/view/profile_screen/widgets/terms_sections.dart';

import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../data/terms_conditions_data.dart';
import '../../utls/custom_back_button.dart';

class TermsAndConditionScreen extends StatefulWidget {
  final VoidCallback onBack;
  const TermsAndConditionScreen({super.key, required this.onBack});

  @override
  State<TermsAndConditionScreen> createState() => _TermsAndConditionScreenState();
}

class _TermsAndConditionScreenState extends State<TermsAndConditionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //app bar
        appBar: AppBar(
          centerTitle: true,
          title: MediumText(
            text: AppStrings.termsAndCondition,
            fontWeight: FontWeight.w500,
            fontSize: 16,
            letterSpacing: -0.02,
          ),
          leadingWidth: 56,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Center(
              child: CustomBackButton(
                onBack: widget.onBack
              ),
            ),
          ),
        ),
        //body
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediumText(text: 'Terms & Conditions', fontWeight: FontWeight.w600, fontSize: 14, letterSpacing: 0),
              Text(
                'Welcome to the Task Manager App. By accessing or using this application, you agree to the following terms and conditions:',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  height: 1.7,
                  color: const Color(0xFF333333),
                ),
              ),

              const SizedBox(height: 22),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: TermsConditionsList.items.length,
                itemBuilder: (context, index) {
                  final item = TermsConditionsList.items[index];

                  return TermsSection<TermsConditionsData>(
                    data: item,
                    title: item.title,
                    description: item.description,
                  );
                },
              ),
            ],
                  ),
          ),
        ),
      );
  }
}

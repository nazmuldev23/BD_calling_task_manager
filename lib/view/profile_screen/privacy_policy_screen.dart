import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/view/profile_screen/widgets/terms_sections.dart';

import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../data/privacy_policy_data.dart';
import '../../utls/custom_back_button.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  final VoidCallback onBack;
  const PrivacyPolicyScreen({super.key, required this.onBack});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.privacyPolicy,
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

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MediumText(
                text: 'Privacy Policy – Task Manager App',
                fontWeight: FontWeight.w600,
                fontSize: 14,
                letterSpacing: 0,
              ),

              Text(
                'Your privacy is important to us. This Privacy Policy outlines how the Task Manager App handles your information and protects your data.',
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
                itemCount: PrivacyPolicyList.items.length,
                itemBuilder: (context, index) {
                  final item = PrivacyPolicyList.items[index];

                  return TermsSection<PrivacyPolicyData>(
                    data: item,
                    title: item.title,
                    description: item.description,
                  );
                },
              ),
              SizedBox(height: 15),
              Text(
                'If you have any questions or concerns regarding privacy, please contact us at ',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  height: 1.7,
                  color: const Color(0xFF333333),
                ),
              ),
              Text.rich(
                TextSpan(
                  text: 'support@taskmanagerapp.com.',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF333333),
                    decoration: TextDecoration.underline,
                    decorationColor: const Color(0xFF333333),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

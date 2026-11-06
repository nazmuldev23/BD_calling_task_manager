import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/view/profile_screen/widgets/mail_support_section.dart';
import 'package:task_manager/view/profile_screen/widgets/support_section.dart';

import '../../constant/colors.dart';
import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../utls/custom_back_button.dart';

class HelpAndSupportScreen extends StatelessWidget {
  final VoidCallback onBack;
  const HelpAndSupportScreen({
    super.key,
    required this.onBack
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.helpAndSupport,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(
            child: CustomBackButton(
              onBack: onBack
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            //title
            MediumText(
              text: 'FAQs',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              letterSpacing: 0,
            ),
            //card
            Container(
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Task Title
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MediumText(
                          text: 'How do I create a new task?',
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          letterSpacing: 0,
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ),
                  ),
                  // Divider
                  const Divider(color: Colors.black, thickness: 0.8, height: 1),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: MediumText(
                      text:
                          'Tap the "Add Task" button on the navigation bar. Fill in the task title, due date, priority, and other details — then tap "Save".',
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      letterSpacing: 0,
                    ),
                  ),
                ],
              ),
            ),
            //support sections
            SupportSection(
              text: 'How can I view task details?',
              showArrow: true,
            ),
            SupportSection(
              text: 'Can I mark a task as favorite or important?',
              showArrow: true,
            ),
            SupportSection(
              text: 'How do I edit or delete a task?',
              showArrow: true,
            ),
            SupportSection(
                text: 'Is my data secure?',
                showArrow: true
            ),
            SupportSection(
              text: 'How can I view task details?',
              showArrow: true,
            ),
            MediumText(
              text: 'Need More Help?',
              fontWeight: FontWeight.w500,
              fontSize: 16,
              letterSpacing: 0,
            ),
            MailSupportSection()


          ],
        ),
      ),
    );
  }
}

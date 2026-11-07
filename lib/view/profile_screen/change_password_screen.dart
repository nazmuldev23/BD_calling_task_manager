import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/icons.dart';

import '../../constant/strings.dart';
import '../../constant/text.dart';
import '../../utls/custom_alert_dialog.dart';
import '../../utls/custom_back_button.dart';
import '../../utls/custom_button.dart';
import '../../utls/password_text_field.dart';

class ChangePasswordScreen extends StatefulWidget {
  final VoidCallback onBack;

  const ChangePasswordScreen({
    super.key,
    required this.onBack
  });

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: MediumText(
          text: AppStrings.changePassword,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          letterSpacing: -0.02,
        ),
        leadingWidth: 56,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Center(child: CustomBackButton(onBack: widget.onBack)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MediumText(text: 'Type Password', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            PasswordTextField(hint: 'Enter your current password'),
            MediumText(text: 'New pPassword', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            PasswordTextField(hint: 'Enter your new password'),
            MediumText(text: 'New Confirm password', fontWeight: FontWeight.w500, fontSize: 14, letterSpacing: 0),
            PasswordTextField(hint: 'Enter your confirm password'),
            CustomButton(
              text: 'Update',
              onTap: () {
                Get.dialog(
                  CustomAlertDialog(
                    onConfirm: () {
                      Get.back();

                      Future.delayed(
                        const Duration(milliseconds: 200),
                            () {
                          Get.dialog(
                            CustomAlertDialog(
                              onConfirm: () {
                                Get.back();
                                widget.onBack();
                              },
                              title: 'Success',
                              content: 'Your password has been updated successfully.',
                              icon: Image.asset(AppIcons.successful),
                              showCancelButton: false,
                            ),
                          );
                        },
                      );
                    },
                    title: 'Warning',
                    content: 'Do you want to update your password?',
                    icon: Icon(AppIcons.warning),
                    showCancelButton: true,
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:task_manager/view/auth_screens/otp_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/view/auth_screens/widgets/label_text.dart';

import '../../contorller/auth_controller.dart';
import '../../utls/custom_button.dart';
import '../../utls/custom_textfield_widget.dart';

class VerifyScreen extends StatefulWidget {
  const VerifyScreen({super.key});

  static const String name = '/verify-screen';

  @override
  State<VerifyScreen> createState() => _VerifyScreenState();
}

class _VerifyScreenState extends State<VerifyScreen> {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController emailController =
  TextEditingController();

  final AuthController authController = Get.find<AuthController>();

  Future<void> sendOTP() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final gmail = emailController.text.trim();

    final success = await authController.forgotPassword(gmail);

    if (!mounted) return;

    if (success) {
      Get.to(
            () => const OtpScreen(),
        arguments: {
          'gmail': gmail,
          'purpose': 'PASSWORD_RESET',
        },
      );
    } else {
      Get.snackbar(
        'Verification Failed',
        'Please enter a registered email address.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 250),

                AuthHeading(
                  text: AuthText.verifyHeading,
                ),

                AuthDescription(
                  text: AuthText.verifyDescription,
                ),

                const SizedBox(height: 10),

                LabelText(text: 'Email Address'),

                CustomTextField(
                  hint: 'Enter your email',
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {

                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    }

                    if (!GetUtils.isEmail(value.trim())) {
                      return 'Enter a valid email address';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 60),

                SizedBox(
                  width: double.infinity,
                  child: Obx(
                        () => CustomButton(
                      text: authController.isLoading.value
                          ? 'Sending...'
                          : 'Send',
                      onTap: authController.isLoading.value
                          ? () {}
                          : sendOTP,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

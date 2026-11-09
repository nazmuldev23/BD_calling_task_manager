
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:task_manager/contorller/auth_controller.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/view/auth_screens/widgets/otp_text_field.dart';

import '../../constant/icons.dart';
import '../../utls/custom_alert_dialog.dart';
import '../../utls/custom_button.dart';
import 'login_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  static const String name = '/otp-screen';

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  final AuthController authController =
  Get.find<AuthController>();

  String otp = '';

  late final String gmail;

  @override
  void initState() {
    super.initState();

    gmail = Get.arguments as String;
  }

  Future<void> verifyOTP() async {

    if (otp.length != 6) {
      Get.snackbar(
        'Warning',
        'Please enter 6 digit OTP',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final success = await authController.verifyOtp(
      gmail: gmail,
      otp: otp,
    );

    if (success) {
      Get.dialog(
        CustomAlertDialog(
          onConfirm: () {
            Get.back();

            Get.offAll(
                  () => const LoginScreen(),
            );
          },
          title: 'Success',
          content: 'Your email has been verified. Please login.',
          icon: Image.asset(AppIcons.successful),
          confirmButtonText: 'OK',
          showCancelButton: false,
        ),
        barrierDismissible: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 250),

              AuthHeading(
                text: AuthText.otpHeading,
              ),

              AuthDescription(
                text: AuthText.otpDescription,
              ),

              const SizedBox(height: 10),

              OtpTextField(
                length: 6,
                onCompleted: (value) {
                  otp = value;
                  debugPrint('Received OTP: $otp');
                },
              ),

              const SizedBox(height: 50),

              SizedBox(
                width: double.infinity,
                child: Obx(
                      () => CustomButton(
                    text: authController.isLoading.value
                        ? 'Verifying...'
                        : 'Confirm',
                    onTap: () {
                      if (authController.isLoading.value) {
                        return;
                      }

                      verifyOTP();
                    },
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

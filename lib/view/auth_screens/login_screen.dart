import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';
import 'package:task_manager/view/auth_screens/sign_up_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/widgets/divider.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/utls/password_text_field.dart';
import 'package:task_manager/view/auth_screens/widgets/chack_box.dart';
import 'package:task_manager/view/auth_screens/widgets/sign_up_button.dart';
import 'package:task_manager/view/auth_screens/widgets/label_text.dart';

import '../../utls/custom_button.dart';
import '../../utls/custom_textfield_widget.dart';
import '../main_screen/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String name = '/login-screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 200),
                AuthHeading(text: AuthText.loginHeading),
                AuthDescription(text: AuthText.loginDescription),
                LabelText(text: 'Email Address'),
                CustomTextField(hint: AuthText.emailHinText),
                LabelText(text: 'Password'),
                PasswordTextField(hint: 'Enter your password'),
                ChackBox(text: 'Remember me'),
                OrDivider(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    DescriptionText(
                      text: 'Don’t have an account?',
                      fontSize: 14,
                      letterSpacing: 0.1,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(width: 4),
                    SignUpButton(
                      text: 'Sign Up',
                      onTap: () {
                        Navigator.pushNamed(context, SignUpScreen.name);
                      },
                    ),
                  ],
                ),
                Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Log In',
                      onTap: () {
                        Get.dialog(
                          CustomAlertDialog(
                            title: 'Log Out',
                            content: 'Are you sure you want to log out of your account?',
                            onConfirm: () {
                              Get.back(); // Dialog close
                              Get.offAll(() => MainScreen());
                            },
                          ),
                        );
                      },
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

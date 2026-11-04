import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/view/auth_screens/sign_up_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/verify_screen.dart';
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
                TextButton(
                  onPressed: () {
                    Get.to(() => VerifyScreen());
                  },
                  child: Text(
                    'Forget password',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Color(0xFFEF4444),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Log In',
                      onTap: () {
                        Get.offAll(() => MainScreen());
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

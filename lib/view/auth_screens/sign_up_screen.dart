import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_manager/view/auth_screens/login_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/verify_screen.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/view/auth_screens/widgets/divider.dart';
import 'package:task_manager/utls/password_text_field.dart';
import 'package:task_manager/view/auth_screens/widgets/chack_box.dart';
import 'package:task_manager/view/auth_screens/widgets/sign_up_button.dart';
import 'package:task_manager/view/auth_screens/widgets/label_text.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';

import '../../constant/text.dart';
import '../../utls/custom_button.dart';
import '../../utls/custom_textfield_widget.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up-screen';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                SizedBox(height: 50),
                AuthHeading(text: AuthText.sinUpHeading),
                AuthDescription(text: AuthText.sinUpDescription),
                LabelText(text: 'First Name'),
                CustomTextField(hint: AuthText.fastNameHint),
                LabelText(text: 'Last Name'),
                CustomTextField(hint: AuthText.lastNameHint),
                LabelText(text: 'Email Address'),
                CustomTextField(hint: AuthText.emailHinText),
                LabelText(text: 'Address'),
                CustomTextField(hint: AuthText.addressHint),
                LabelText(text: 'PassWord'),
                PasswordTextField(hint: 'Enter your password',),
                LabelText(text: 'Confirm password'),
                PasswordTextField(hint: 'Enter your confirm',),
                ChackBox(
                  text: 'I agree to the Terms & Conditions and Privacy Policy.',
                ),
                OrDivider(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    DescriptionText(text: 'Don’t have an account?', fontSize: 14,letterSpacing: 0.1, textAlign: TextAlign.center,),
                    SizedBox(width: 4),
                    SignUpButton(text: 'Log In',onTap: (){Navigator.pushNamed(context, LoginScreen.name);},),
                  ],
                ),
                Center(
                    child: SizedBox(
                      width: double.infinity,
                        child: CustomButton(
                          text: 'Continue', onTap: () {
                            Get.to(()=> MainScreen());
                        },)
                    )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:task_manager/constant/text.dart';
import 'package:task_manager/utls/custom_button.dart';
import 'package:task_manager/utls/custom_textfield_widget.dart';
import 'package:task_manager/view/auth_screens/sign_up_screen.dart';
import 'package:task_manager/view/auth_screens/verify_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/widgets/divider.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/view/auth_screens/widgets/chack_box.dart';
import 'package:task_manager/view/auth_screens/widgets/sign_up_button.dart';
import 'package:task_manager/view/auth_screens/widgets/label_text.dart';
import '../../constant/colors.dart';
import '../../contorller/auth_controller.dart';
import '../main_screen/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String name = '/login-screen';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController authController = Get.put(AuthController());

  bool isRememberPassword = false;

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 200),

                  AuthHeading(text: AuthText.loginHeading),

                  AuthDescription(text: AuthText.loginDescription),

                  const SizedBox(height: 10),

                  LabelText(text: 'Email Address'),

                  CustomTextField(
                    hint: 'Enter your email',
                    // labelText: 'Email Address',
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    // prefixIcon: const Icon(Icons.email_outlined),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Email is required';
                      }
                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return 'Enter a valid email';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  LabelText(text: 'Password'),

                  CustomTextField(
                    hint: 'Enter your password',
                    controller: passwordController,
                    isPassword: true,
                    // prefixIcon: const Icon(Icons.lock_outline),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }

                      if (value.length < 8) {
                        return 'Password must be at least 8 characters';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  ChackBox(
                    text: 'Remember me',
                    value: isRememberPassword,
                    onChanged: (value) {
                      setState(() {
                        isRememberPassword = value;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  OrDivider(),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      DescriptionText(
                        text: 'Don’t have an account?',
                        fontSize: 14,
                        letterSpacing: 0.1,
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(width: 4),

                      SignUpButton(
                        text: 'Sign Up',
                        onTap: () {
                          Get.to(() => SignUpScreen());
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
                        color: const Color(0xFFEF4444),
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
                          if (!authController.isLoading.value) {
                            if (_formKey.currentState!.validate()) {
                              authController.login(
                                email: emailController.text.trim(),
                                password: passwordController.text,
                              );
                            }
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 30,),
                  Obx(
                        () =>
                    authController.isLoading.value
                        ? const SpinKitFadingFour(
                      color: AppColors.primaryColor,
                      size: 30,
                    )
                        : const SizedBox.shrink(),
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

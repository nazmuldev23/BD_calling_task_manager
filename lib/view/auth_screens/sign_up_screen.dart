
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

import 'package:task_manager/view/auth_screens/login_screen.dart';
import 'package:task_manager/view/auth_screens/string/auth_strings.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_description.dart';
import 'package:task_manager/view/auth_screens/widgets/auth_heading.dart';
import 'package:task_manager/view/auth_screens/widgets/divider.dart';
import 'package:task_manager/view/auth_screens/widgets/chack_box.dart';
import 'package:task_manager/view/auth_screens/widgets/sign_up_button.dart';
import 'package:task_manager/view/auth_screens/widgets/label_text.dart';

import '../../constant/colors.dart';
import '../../contorller/auth_controller.dart';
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

  // Auth Controller
  final AuthController authController = Get.put(AuthController());

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Text Editing Controllers
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Terms & Conditions
  bool isAgreed = false;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    addressController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  // Sign Up Function
  void signUp() {
    // Form Validation
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Terms & Conditions Validation
    if (!isAgreed) {
      Get.snackbar(
        'Warning',
        'Please agree to Terms & Conditions',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Sign Up API Call
    authController.signup(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
      address: addressController.text.trim(),
      gmail: emailController.text.trim(),
      password: passwordController.text,
    );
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

                  const SizedBox(height: 50),

                  // Heading
                  AuthHeading(
                    text: AuthText.sinUpHeading,
                  ),

                  // Description
                  AuthDescription(
                    text: AuthText.sinUpDescription,
                  ),

                  const SizedBox(height: 10),

                  // First Name
                  LabelText(text: 'First Name'),

                  CustomTextField(
                    hint: 'e.g. Kristin',
                    controller: firstNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'First name is required';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Last Name
                  LabelText(text: 'Last Name'),

                  CustomTextField(
                    hint: 'e.g. Cooper',
                    controller: lastNameController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Last name is required';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Email Address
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
                        return 'Enter a valid email';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Address
                  LabelText(text: 'Address'),

                  CustomTextField(
                    hint: AuthText.addressHint,
                    controller: addressController,
                    keyboardType: TextInputType.streetAddress,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Address is required';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Password
                  LabelText(text: 'Password'),

                  CustomTextField(
                    hint: 'Enter your password',
                    controller: passwordController,
                    isPassword: true,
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

                  // Confirm Password
                  LabelText(text: 'Confirm Password'),

                  CustomTextField(
                    hint: 'Enter your confirm password',
                    controller: confirmPasswordController,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Confirm password is required';
                      }

                      if (value != passwordController.text) {
                        return 'Password does not match';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 10),

                  // Terms & Conditions
                  ChackBox(
                    text: 'I agree to the Terms & Conditions and Privacy Policy.',
                    value: isAgreed,
                    onChanged: (value) {
                      setState(() {
                        isAgreed = value;
                      });
                    },
                  ),

                  const SizedBox(height: 10),

                  // Divider
                  OrDivider(),

                  const SizedBox(height: 10),

                  // Login Navigation
                  Row(
                    children: [
                      DescriptionText(
                        text: 'Already have an account?',
                        fontSize: 14,
                        letterSpacing: 0.1,
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(width: 4),

                      SignUpButton(
                        text: 'Log In',
                        onTap: () {
                          Get.to(() => const LoginScreen());
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Continue',
                      onTap: () {
                        if (authController.isLoading.value) return;

                        signUp();
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Obx(
                        () => authController.isLoading.value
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

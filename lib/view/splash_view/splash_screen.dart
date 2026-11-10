
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:task_manager/constant/colors.dart';
import 'package:task_manager/constant/images.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_1.dart';

import '../auth_screens/login_screen.dart';
import '../main_screen/main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    checkLoginStatus(); // Function call
  }

  Future<void> checkLoginStatus() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final box = GetStorage();

    final token = box.read('token');
    final isFirstTime = box.read('isFirstTime') ?? true;

    if (token != null && token.toString().isNotEmpty) {

      Get.offAll(() => MainScreen());

    } else if (isFirstTime == true) {

      Get.offAll(() => Onboarding1());

    } else {

      Get.offAll(() => LoginScreen());

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Image.asset(
          AppImages.logo,
          height: 200,
          width: 200,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/view/add_task/add_task_screen.dart';
import 'package:task_manager/view/auth_screens/login_screen.dart';
import 'package:task_manager/view/auth_screens/new_password_screen.dart';
import 'package:task_manager/view/auth_screens/otp_screen.dart';
import 'package:task_manager/view/auth_screens/sign_up_screen.dart';
import 'package:task_manager/view/auth_screens/verify_screen.dart';
import 'package:task_manager/view/home/screens/home_screen.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_1.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_2.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_3.dart';
import 'package:task_manager/view/profile_screen/profile_screen.dart';
import 'package:task_manager/view/splash_view/splash_screen.dart';

import 'constant/colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Task Manager',
      theme: ThemeData(
        //app bar theme
        appBarTheme: AppBarThemeData(
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        //Scaffold background color
        scaffoldBackgroundColor: Colors.white,
        //elevated button theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          ),
        ),
      ),
      initialRoute: MainScreen.name,
      getPages: [
    GetPage(
      name: SplashScreen.name,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: Onboarding1.name,
      page: () => const Onboarding1(),
    ),
    GetPage(
      name: Onboarding2.name,
      page: () => const Onboarding2(),
    ),
    GetPage(
      name: Onboarding3.name,
      page: () => const Onboarding3(),
    ),
    GetPage(
      name: LoginScreen.name,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: SignUpScreen.name,
      page: () => const SignUpScreen(),
    ),
    GetPage(
      name: VerifyScreen.name,
      page: () => const VerifyScreen(),
    ),
    GetPage(
      name: OtpScreen.name,
      page: () => const OtpScreen(),
    ),
    GetPage(
      name: NewPasswordScreen.name,
      page: () => const NewPasswordScreen(),
    ),
    GetPage(
      name: MainScreen.name,
      page: () => const MainScreen(),
    ),
    GetPage(
      name: HomeScreen.name,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: AddTaskScreen.name,
      page: () => const AddTaskScreen(),
    ),
    GetPage(
      name: ProfileScreen.name,
      page: () => const ProfileScreen(),
    ),
  ],
    );
  }
}




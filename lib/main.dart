import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:task_manager/view/auth_screens/login_screen.dart';
import 'package:task_manager/view/auth_screens/new_password_screen.dart';
import 'package:task_manager/view/auth_screens/otp_screen.dart';
import 'package:task_manager/view/auth_screens/sign_up_screen.dart';
import 'package:task_manager/view/auth_screens/verify_screen.dart';
import 'package:task_manager/view/main_screen/main_screen.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_1.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_2.dart';
import 'package:task_manager/view/onboarding_screen/onboarding_3.dart';
import 'package:task_manager/view/splash_view/splash_screen.dart';

import 'constant/colors.dart';
import 'contorller/user_controller.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();
  Get.put(UserController(), permanent: true);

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
      home: SplashScreen(),
    );
  }
}

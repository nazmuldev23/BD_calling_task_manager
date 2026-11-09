
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/view/auth_screens/otp_screen.dart';

import '../constant/api_urls.dart';
import '../data/models/sign_up_model.dart';
import '../data/services/api_service.dart';
import '../data/models/login_model.dart';

import '../view/auth_screens/verify_screen.dart';
import '../view/main_screen/main_screen.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;

  // ================= LOGIN =================

  Future<void> login({
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.login,
        {
          'email': email,
          'password': password,
        },
      );

      final loginModel = LoginModel.fromJson(response);

      if (loginModel.success &&
          loginModel.data?.accessToken != null) {
        debugPrint('Login: ${loginModel.message}');
        debugPrint('Name: ${loginModel.data?.user?.firstName}');

        Get.snackbar('Success', loginModel.message);

        Get.offAll(() => MainScreen());
      } else {
        Get.snackbar('Login Failed', loginModel.message);
      }
    } catch (e) {
      Get.snackbar('Login Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ================= SIGN UP =================

  Future<void> signup({
    required String firstName,
    required String lastName,
    required String address,
    required String gmail,
    required String password,
  }) async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.signUp,
        {
          'first_name': firstName.trim(),
          'last_name': lastName.trim(),
          'address': address.trim(),
          'gmail': gmail.trim(),
          'password': password,
        },
      );

      final signupModel = SignupModel.fromJson(response);

      if (signupModel.success) {
        Get.snackbar(
          'Success',
          signupModel.message,
        );

        Get.to(
              () => OtpScreen(),
          arguments: signupModel.data?.gmail ?? gmail.trim(),
        );
      } else {
        Get.snackbar(
          'Sign Up Failed',
          signupModel.message,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Sign Up Failed',
        e.toString(),
      );
    } finally {
      isLoading.value = false;
    }
  }
}

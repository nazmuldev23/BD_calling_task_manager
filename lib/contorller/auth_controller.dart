
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:task_manager/contorller/user_controller.dart';

import '../constant/api_urls.dart';
import '../data/models/sign_up_model.dart';
import '../data/models/verify_otp_model.dart';
import '../data/models/login_model.dart';
import '../data/services/api_service.dart';

import '../view/auth_screens/otp_screen.dart';
import '../view/main_screen/main_screen.dart';

class AuthController extends GetxController {
  final isLoading = false.obs;

  final GetStorage _box = GetStorage();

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
          'gmail': email.trim(),
          'password': password,
        },
      );

      debugPrint('Login Response: $response');

      final loginModel = LoginModel.fromJson(response);

      if (loginModel.success &&
          loginModel.data?.accessToken != null &&
          loginModel.data!.accessToken!.isNotEmpty) {

        // Save Access Token
        final token = loginModel.data!.accessToken!;

        await _box.write('access_token', token);

        // Verify Token Saved
        final savedToken = _box.read<String>('access_token');

        debugPrint('Token Saved: ${savedToken != null}');
        debugPrint('Token Length: ${savedToken?.length ?? 0}');

        // Save User Data
        final userController = Get.find<UserController>();

        await userController.saveUserData(
          firstName:
          loginModel.data?.user?.firstName?.trim().isNotEmpty == true
              ? loginModel.data!.user!.firstName!.trim()
              : userController.firstName,
          lastName:
          loginModel.data?.user?.lastName?.trim().isNotEmpty == true
              ? loginModel.data!.user!.lastName!.trim()
              : userController.lastName,
          gmail: email.trim(),
          address:
          loginModel.data?.user?.address?.trim().isNotEmpty == true
              ? loginModel.data!.user!.address!.trim()
              : userController.address,
        );

        debugPrint('Home User: ${userController.userData}');

        Get.snackbar(
          'Success',
          loginModel.message,
          snackPosition: SnackPosition.BOTTOM,
        );

        Get.offAll(() => MainScreen());
      } else {
        Get.snackbar(
          'Login Failed',
          loginModel.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      debugPrint('Login Error: $e');

      Get.snackbar(
        'Login Failed',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
      );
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
        await Get.find<UserController>().saveUserData(
          firstName: firstName.trim(),
          lastName: lastName.trim(),
          gmail: gmail.trim(),
          address: address.trim(),
        );

        Get.snackbar(
          'Success',
          signupModel.message,
          snackPosition: SnackPosition.BOTTOM,
        );

        Get.to(
              () => const OtpScreen(),
          arguments: {
            'gmail': gmail.trim(),
            'purpose': 'VERIFICATION',
          },
        );
      } else {
        Get.snackbar(
          'Sign Up Failed',
          signupModel.message,
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Sign Up Failed',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ================= VERIFY OTP =================

  Future<bool> verifyOtp({
    required String gmail,
    required String otp,
    required String purpose,
  }) async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.verifyOtp,
        {
          'gmail': gmail.trim(),
          'otp': otp.trim(),
          'purpose': purpose,
        },
      );

      if (response['success'] == true) {
        return true;
      }

      Get.snackbar(
        'Failed',
        response['message']?.toString() ??
            'OTP verification failed',
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } catch (e) {
      Get.snackbar(
        'Verification Error',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // ================= FORGOT PASSWORD =================

  Future<bool> forgotPassword(String gmail) async {
    try {
      isLoading.value = true;

      final response = await ApiService.post(
        ApiUrls.forgotPassword,
        {
          'gmail': gmail.trim(),
        },
      );

      debugPrint('Forgot Password Response: $response');

      if (response['success'] == true) {
        return true;
      }

      Get.snackbar(
        'Failed',
        response['message']?.toString() ??
            'Email verification failed',
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } catch (e) {
      debugPrint('Forgot Password Error: $e');

      Get.snackbar(
        'Failed',
        e.toString().replaceFirst('Exception: ', ''),
        snackPosition: SnackPosition.BOTTOM,
      );

      return false;
    } finally {
      isLoading.value = false;
    }
  }
}

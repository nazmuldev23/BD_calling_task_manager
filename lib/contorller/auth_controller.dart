import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/api_urls.dart';
import '../data/services/api_service.dart';
import '../data/models/login_model.dart';
import '../view/main_screen/main_screen.dart';

class AuthController extends GetxController {

  final isLoading = false.obs;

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

      // Convert JSON to Model
      final loginModel = LoginModel.fromJson(response);

      debugPrint('Message: ${loginModel.message}');

      if (loginModel.success) {

        // Token
        debugPrint('Token: ${loginModel.data?.token}');

        // User Name
        debugPrint('Name: ${loginModel.data?.user?.name}');

        Get.snackbar(
          'Success',
          loginModel.message,
        );

        Get.offAll(() => MainScreen());

      } else {

        Get.snackbar(
          'Login Failed',
          loginModel.message,
        );
      }

    } catch (e) {

      Get.snackbar(
        'Error',
        e.toString(),
      );

    } finally {
      isLoading.value = false;
    }
  }
}
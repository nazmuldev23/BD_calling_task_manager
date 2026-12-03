import 'dart:convert';

import 'package:get/get.dart';
import 'package:task_manager/constant/api_urls.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:http/http.dart' as http;

import '../data/models/profile_model.dart';
import '../utls/custom_toast_message.dart';

class ProfileController extends GetxController {
  //loading state
  var isLoading = false.obs;

  //storage service
  final StorageService _storageService = StorageService();

  //profile data
  var profileData = ProfileData().obs;

  @override
  void onInit() {
    super.onInit();
    getProfile();
  }

  //Function / method create
  Future<void> getProfile() async {
    try {
      isLoading(true);
      String token = _storageService.read<String>('access_token') ?? '';

      var response = await http.get(
        Uri.parse(ApiUrls.profile),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      //convert json to dart
      var responseBody = jsonDecode(response.body);
      print("get profile ========== ${response.statusCode} ${response.body}");

      if (responseBody['success'] == true) {
        ProfileModel profileModel = ProfileModel.fromJson(responseBody);
        profileData.value = profileModel.data ?? ProfileData();
      } else {
        String errorMessage =
            responseBody['message'] ?? 'Failed to load profile';
        CustomToast.showToast(errorMessage, isError: true);
      }
    } catch (error) {
      CustomToast.showToast(
        "Something went wrong. Please check your connection.",
        isError: true,
      );

      print("Get profile error: $error");
    } finally {
      isLoading(false);
    }
  }
}

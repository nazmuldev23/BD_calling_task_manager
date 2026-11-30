
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/constant/api_urls.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:task_manager/data/models/task_model.dart';
import 'package:task_manager/utls/custom_alert_dialog.dart';

class AddTaskController extends GetxController {
  var isLoading = false.obs;

  final StorageService _storageService = StorageService();

  Future<bool> addTask({
    required String title,
    required String description,
    required TaskStatus status,
  }) async {
    try {
      isLoading(true);

      final token =
          _storageService.read<String>('access_token') ?? '';

      if (token.trim().isEmpty) {
        Get.dialog(
          CustomAlertDialog(
            onConfirm: () => Get.back(),
            title: 'Error',
            content: 'Authorization token not found',
            icon: Icon(AppIcons.warning),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          ),
        );

        return false;
      }

      // Request body
      final body = {
        'title': title.trim(),
        'content': description.trim(),
        'status': status.apiValue,
      };

      debugPrint('Request Body: ${jsonEncode(body)}');

      // POST API request
      final response = await http.post(
        Uri.parse(ApiUrls.tasks),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      debugPrint('Status Code: ${response.statusCode}');
      debugPrint('Response: ${response.body}');

      final responseBody = jsonDecode(response.body);

      if ((response.statusCode == 200 ||
          response.statusCode == 201) &&
          responseBody['success'] == true) {
        Get.dialog(
          CustomAlertDialog(
            onConfirm: () => Get.back(),
            title: 'Success',
            content: 'Task added successfully',
            icon: Image.asset(AppIcons.successful),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          ),
        );

        return true;
      } else {
        Get.dialog(
          CustomAlertDialog(
            onConfirm: () => Get.back(),
            title: 'Error',
            content: responseBody['message'] ??
                'Failed to add task',
            icon: Icon(AppIcons.warning),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          ),
        );

        return false;
      }
    } catch (e) {
      debugPrint('Add Task Error: $e');

      Get.dialog(
        CustomAlertDialog(
          onConfirm: () => Get.back(),
          title: 'Error',
          content: 'Something went wrong. Please try again.',
          icon: Icon(AppIcons.warning),
          showCancelButton: false,
          confirmButtonText: 'Ok',
        ),
      );

      return false;
    } finally {
      isLoading(false);
    }
  }
}

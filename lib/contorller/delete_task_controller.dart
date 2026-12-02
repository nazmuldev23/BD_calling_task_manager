import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:task_manager/constant/api_urls.dart';
import 'package:task_manager/constant/icons.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:http/http.dart' as http;
import 'package:task_manager/utls/custom_alert_dialog.dart';

import '../utls/custom_toast_message.dart';
import 'all_task_controller.dart';

class DeleteTaskController extends GetxController{
  final StorageService _storageService = StorageService();

  var deletingIds = <String>{}.obs;

  //delete task function/method create

  Future<bool> deleteTask(String id,{required VoidCallback onSuccess}) async {
    try {
      deletingIds.add(id);

      String token =
          _storageService.read<String>('access_token') ?? '';

      if (token.isEmpty) {
        CustomToast.showToast(
          'Authorization token not found',
          isError: true,
        );
        return false;
      }

      final response = await http.delete(
        Uri.parse("${ApiUrls.tasks}/$id"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print(
        "Delete task ========== ${response.statusCode} ${response.body}",
      );

      bool success =
          response.statusCode >= 200 && response.statusCode < 300;

      String? message;

      if (response.body.isNotEmpty) {
        final responseBody = jsonDecode(response.body);
        success = success && responseBody['success'] == true;
        message = responseBody['message'];
      }

      if (success) {
        Get.find<AllTaskController>().removeTask(id);

        Get.dialog(
          CustomAlertDialog(
            onConfirm: () async{
              Get.back(); // Dialog close
              onSuccess();
            },
            title: 'Success',
            content: message ?? 'The task has been permanently deleted.',
            icon: Image.asset(AppIcons.successful),
            showCancelButton: false,
            confirmButtonText: 'Ok',
          ),
          barrierDismissible: false,
        );

        return true;
      } else {
        CustomToast.showToast(
          message ?? 'Failed to delete task',
          isError: true,
        );
        return false;
      }
    } catch (error) {
      print("Delete task error: $error");

      CustomToast.showToast(
        'Something went wrong. Please check your connection.',
        isError: true,
      );

      return false;
    } finally {
      deletingIds.remove(id);
    }
  }


}
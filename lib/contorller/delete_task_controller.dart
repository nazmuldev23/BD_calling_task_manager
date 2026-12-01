import 'dart:convert';

import 'package:get/get.dart';
import 'package:task_manager/constant/api_urls.dart';
import 'package:task_manager/constant/local_storage.dart';
import 'package:http/http.dart' as http;

import '../utls/custom_toast_message.dart';
import 'all_task_controller.dart';

class DeleteTaskController extends GetxController{
  final StorageService _storageService = StorageService();

  var deletingIds = <String>{}.obs;

  //delete task function/method create
  Future<void> deleteTask (String id) async {
    try {
      deletingIds.add(id);
      String token = _storageService.read<String>('access_token') ?? '';

      //http delete request
      var response = await http.delete(
        Uri.parse("${ApiUrls.tasks}/$id"),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        }
      );
       print("delete task ========== ${response.statusCode} ${response.body}");
       bool success = response.statusCode >= 200 && response.statusCode < 300;
       String? message;
       if (response.body.isNotEmpty) {
         var responseBody = jsonDecode(response.body);
        success = responseBody['success'] == true;
        message = responseBody['message'];
       }
       if (success) {
        /// list theke remove kori, abar api call lagbe na
        Get.find<AllTaskController>().removeTask(id);
        CustomToast.showToast(message ?? "Task deleted");
      } else {
        CustomToast.showToast(message ?? 'Failed to delete task', isError: true);
      }
    } catch (error) {
      CustomToast.showToast(
        "Something went wrong. Please check your connection.",
        isError: true,
      );
      print("Delete task error: $error");
    } finally {
      deletingIds.remove(id);
    }
  }

}
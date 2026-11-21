import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../data/models/legel_model.dart';
import '../utls/custom_toast_message.dart';

class LegalController extends GetxController {
  var isLoading = false.obs;
  /// eikahen data
  var legalData = LegalModel().obs;

  Future<void> fetchLegalContent(String url) async {
    try {
      isLoading(true);
      legalData.value = LegalModel();

      var response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      var responseBody = jsonDecode(response.body);

      if (responseBody['success'] == true) {
        legalData.value = LegalModel.fromJson(responseBody);
      } else {
        String errorMessage = responseBody['message'] ?? 'Failed to fetch content';
        CustomToast.showToast(errorMessage, isError: true);
      }
    } catch (error) {
      CustomToast.showToast(
        "Something went wrong. Please check your connection.",
        isError: true,
      );
    } finally {
      isLoading(false);
    }
  }
}
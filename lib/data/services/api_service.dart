
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<Map<String, dynamic>> post(
      String url,
      Map<String, dynamic> body,
      ) async {
    try {
      debugPrint('========== API REQUEST ==========');
      debugPrint('URL: $url');
      debugPrint('BODY: ${jsonEncode(body)}');

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );

      debugPrint('========== API RESPONSE ==========');
      debugPrint('Status Code: ${response.statusCode}');
      debugPrint('Response Body: ${response.body}');

      final dynamic decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('Invalid server response format');
      }

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        return decoded;
      }

      throw Exception(
        '${decoded['message'] ?? 'Something went wrong'}'
            '${decoded['errors'] != null ? '\n${decoded['errors']}' : ''}',
      );
    } catch (e) {
      debugPrint('API SERVICE ERROR: $e');
      rethrow;
    }
  }
}

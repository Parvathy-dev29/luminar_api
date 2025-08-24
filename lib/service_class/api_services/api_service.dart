import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:luminar_api/app_config/app_config.dart';

class ApiService {
  static Future<String?> getData({
    required String endpointUrl,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpointUrl");
    final response = await http.get(url, headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
  }

  static Future<String?> post({
    required String endpointUrl,
    Map? postbody,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpointUrl");
    final response = await http.post(
      url,
      body: jsonEncode(postbody),
      headers: headers,
    );
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
  }

  static Future<String?> putData({
    required String endpointUrl,
    Map? postbody,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpointUrl");
    final response = await http.put(url, body: postbody, headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
  }

  static Future<String?> patchData({
    required String endpointUrl,
    Map? postbody,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpointUrl");
    final response = await http.patch(url, body: postbody, headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
  }

  static Future<String?> deleteData({
    required String endpointUrl,
    Map? postbody,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse("${AppConfig.baseUrl}$endpointUrl");
    final response = await http.delete(url, body: postbody, headers: headers);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
  }
}

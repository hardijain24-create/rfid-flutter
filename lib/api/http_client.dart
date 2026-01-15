import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';

class ApiClient {
  static Future<http.Response> get(String endpoint,
      {Map<String, String>? headers}) async {
    final uri = Uri.parse("${ApiConfig.baseUrl}$endpoint");
    return await http
        .get(uri, headers: headers)
        .timeout(ApiConfig.timeout);
  }

  static Future<http.Response> post(String endpoint,
      {Map<String, String>? headers, Object? body}) async {
    final uri = Uri.parse("${ApiConfig.baseUrl}$endpoint");
    return await http
        .post(uri,
            headers: {
              "Content-Type": "application/json",
              if (headers != null) ...headers,
            },
            body: jsonEncode(body))
        .timeout(ApiConfig.timeout);
      }
      
  
  static Future<http.Response> patch(
  String endpoint, {
  Map<String, String>? headers,
  Object? body,
}) async {
  final uri = Uri.parse("${ApiConfig.baseUrl}$endpoint");

  return await http
      .patch(
        uri,
        headers: {
          "Content-Type": "application/json",
          if (headers != null) ...headers,
        },
        body: jsonEncode(body),
      )
      .timeout(ApiConfig.timeout);
}
}

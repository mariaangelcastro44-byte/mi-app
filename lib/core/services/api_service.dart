import 'package:http/http.dart' as http;

import 'dart:convert';

class ApiService {
  static Future<http.Response> get(String url) {
    return http.get(Uri.parse(url));
  }

  static Future<http.Response> post(String url, Map data) {
    return http.post(
      Uri.parse(url),
      body: jsonEncode(data),
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
    );
  }

  static Future<http.Response> delete(String url) {
    return http.delete(Uri.parse(url));
  }

  static Future<http.Response> put(String url, Map data) {
    return http.put(Uri.parse(url), body: data);
  }
}

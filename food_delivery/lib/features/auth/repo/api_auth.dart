import 'dart:convert';
import 'package:food_delivery/core/constant.dart';
import 'package:food_delivery/features/auth/model/user.dart';
import 'package:http/http.dart' as http;



class ApiAuth {
  /// تسجيل الدخول
  static Future<User> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('$baseUrl/api/auth/login');
    final res = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'email': email,
            'password': password,
          }),
        )
        .timeout(const Duration(seconds: 15));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      print(data);
      return User.fromJson(data);
    } else {
      try {
        final err = jsonDecode(res.body);
        throw Exception(err['message'] ?? 'Login failed (${res.statusCode}).');
      } catch (_) {
        throw Exception('Login failed (${res.statusCode}).');
      }
    }
  }

  /// تسجيل حساب جديد
  static Future<User> register({
    required String fullName,
    required String email,
    required String password,
    String? phone,
  }) async {
    final uri = Uri.parse('$baseUrl/api/auth/register');
    final res = await http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode({
            'fullName': fullName,
            'email': email,
            'password': password,
            if (phone != null && phone.isNotEmpty) 'phone': phone,
          }),
        )
        .timeout(const Duration(seconds: 15));

    if (res.statusCode == 200 || res.statusCode == 201) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      return User.fromJson(data);
    }
    try {
      final err = jsonDecode(res.body);
      throw Exception(err['message'] ?? 'Register failed (${res.statusCode}).');
    } catch (_) {
      throw Exception('Register failed (${res.statusCode}).');
    }
  }

  /// جلب بيانات المستخدم الحالي
  static Future<User> me(String token) async {
    final uri = Uri.parse('$baseUrl/api/auth/me');
    final res = await http.get(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      return User.fromJson(data);
    }
    throw Exception('Failed to fetch profile (${res.statusCode}).');
  }
}

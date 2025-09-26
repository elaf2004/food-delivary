import 'package:shared_preferences/shared_preferences.dart';

/// حفظ التوكن
Future<void> saveToken(String token) async {
  final sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.setString('token', token);
}

/// جلب التوكن
Future<String?> getToken() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  return sharedPreferences.getString('token');
}

/// حذف التوكن
Future<void> removeToken() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  await sharedPreferences.remove('token');
}

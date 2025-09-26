import 'dart:convert';
import 'package:food_delivery/features/home/data/model.dart';
import 'package:http/http.dart' as http;

class RepoHome {
  static const String _base = 'http://10.0.2.2:8080';
  Future<List<FoodItem>> getItems({String? q}) async {
    const path = '$_base/api/restaurants/menu';
    final uri = q == null || q.isEmpty
        ? Uri.parse(path)
        : Uri.parse('$path?q=${Uri.encodeQueryComponent(q)}');

    final res = await http
        .get(uri, headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 15));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      if (data is List) {
        return data
            .map((e) => FoodItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Unexpected response shape');
    } else {
      throw Exception('Failed to load items (${res.statusCode}).');
    }
  }
}

import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class ApiService {
  static const String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<User>> fetchUsers() async {
    final uri = Uri.parse("$baseUrl/users");

    try {
      final response = await http.get(
        uri,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception("❌ Server error: ${response.statusCode}");
      }
    } on TimeoutException {
      throw Exception("⏳ Request timed out. Please check your internet connection.");
    } catch (e) {
      throw Exception("⚠️ Something went wrong: $e");
    }
  }
}

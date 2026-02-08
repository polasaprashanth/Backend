import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news.dart';

class ApiService {
  static const String baseUrl =
      "http://10.0.2.2:8080/api/news";

  // 🔹 1. PUBLIC NEWS (NO LOGIN)
  static Future<List<News>> getPublicNews({String? location}) async {
    final uri = location == null || location == "All"
        ? Uri.parse("$baseUrl/public")
        : Uri.parse("$baseUrl/public?location=$location");

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load news");
    }
  }

  // 🔹 2. SUBMIT NEWS (EMAIL REQUIRED)
  static Future<void> submitNews({
    required String title,
    required String description,
    required String location,
    String? imageUrl,
    required String userEmail,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/submit"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "title": title,
        "description": description,
        "location": location,
        "imageUrl": imageUrl ?? "",
        "email": userEmail, // 👈 WHO POSTED
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to submit news");
    }
  }
}

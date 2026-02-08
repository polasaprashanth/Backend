import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news.dart';

class AdminApiService {
  static const String baseUrl =
      "http://10.0.2.2:8080/api/news/admin";

  // 🔐 Get pending news
  static Future<List<News>> getPendingNews() async {
    final response = await http.get(Uri.parse("$baseUrl/pending"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => News.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load pending news");
    }
  }

  // ✅ Approve
  static Future<void> approveNews(String id) async {
    final response =
    await http.post(Uri.parse("$baseUrl/approve/$id"));

    if (response.statusCode != 200) {
      throw Exception("Approve failed");
    }
  }

  // ❌ Reject
  static Future<void> rejectNews(String id) async {
    final response =
    await http.delete(Uri.parse("$baseUrl/reject/$id"));

    if (response.statusCode != 200) {
      throw Exception("Reject failed");
    }
  }
}

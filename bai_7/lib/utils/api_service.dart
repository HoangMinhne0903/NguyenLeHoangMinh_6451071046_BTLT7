import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  // MockAPI endpoint - thay YOUR_PROJECT_ID bằng ID project của bạn trên mockapi.io
  static const String baseUrl =
      'https://69e6264fce4e908a155f0d5a.mockapi.io';

  static Future<List<NewsModel>> fetchNews() async {
    final response = await http.get(Uri.parse('$baseUrl/news'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => NewsModel.fromJson(json)).toList();
    } else {
      throw Exception('Lỗi tải dữ liệu: ${response.statusCode}');
    }
  }
}
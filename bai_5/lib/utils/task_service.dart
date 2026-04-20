import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';
import '../utils/constants.dart';

class TaskService {
  final String _baseUrl = AppConstants.baseUrl;

  Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse('$_baseUrl/tasks'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Task.fromJson(json)).toList();
    } else {
      throw Exception('Không thể tải danh sách task');
    }
  }

  // Xóa task theo id
  Future<bool> deleteTask(String id) async {
    final response = await http.delete(Uri.parse('$_baseUrl/tasks/$id'));
    return response.statusCode == 200;
  }
}
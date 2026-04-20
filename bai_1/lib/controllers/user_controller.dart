import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../utils/api_constants.dart';

class UserController {
  Future<List<User>> fetchUsers() async {
    try {
      final uri = Uri.parse(ApiConstants.usersUrl);

      final response = await http
          .get(uri, headers: {'Content-Type': 'application/json'})
          .timeout(
        Duration(seconds: ApiConstants.timeoutSeconds),
        onTimeout: () => throw Exception('Kết nối quá thời gian chờ'),
      );

      if (response.statusCode == 200) {
        // Parse JSON array → List<User>
        final List<dynamic> jsonList = jsonDecode(response.body) as List;
        return jsonList
            .map((json) => User.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Lỗi server: ${response.statusCode} ${response.reasonPhrase}',
        );
      }
    } on FormatException {
      throw Exception('Dữ liệu trả về không hợp lệ (JSON parse error)');
    } catch (e) {
      rethrow;
    }
  }
}
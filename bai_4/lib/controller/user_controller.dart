import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../utils/app_constants.dart';

class UserController extends ChangeNotifier {
  bool _isLoadingGet = false;
  bool _isLoadingPut = false;
  UserModel? _currentUser;
  UserModel? _updatedUser;
  String? _errorMessage;

  bool get isLoadingGet => _isLoadingGet;
  bool get isLoadingPut => _isLoadingPut;
  UserModel? get currentUser => _currentUser;
  UserModel? get updatedUser => _updatedUser;
  String? get errorMessage => _errorMessage;

  /// GET: Load dữ liệu user cũ từ server
  Future<void> loadUser(String userId) async {
    _isLoadingGet = true;
    _errorMessage = null;
    _updatedUser = null;
    notifyListeners();

    try {
      final url = Uri.parse(
          '${AppConstants.baseUrl}${AppConstants.usersEndpoint}/$userId');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        _currentUser = UserModel.fromJson(json);
      } else {
        _errorMessage = 'Không tải được dữ liệu (${response.statusCode})';
      }
    } catch (e) {
      _errorMessage = 'Lỗi kết nối: $e';
    }

    _isLoadingGet = false;
    notifyListeners();
  }

  /// PUT: Gửi dữ liệu đã chỉnh sửa lên server
  Future<bool> updateUser(String userId, UserModel updatedData) async {
    _isLoadingPut = true;
    _errorMessage = null;
    notifyListeners();

    bool success = false;
    try {
      final url = Uri.parse(
          '${AppConstants.baseUrl}${AppConstants.usersEndpoint}/$userId');

      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(updatedData.toJson()),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        _updatedUser = UserModel.fromJson(json);
        _currentUser = _updatedUser;
        success = true;
      } else {
        _errorMessage = 'Cập nhật thất bại (${response.statusCode})';
      }
    } catch (e) {
      _errorMessage = 'Lỗi kết nối: $e';
    }

    _isLoadingPut = false;
    notifyListeners();
    return success;
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
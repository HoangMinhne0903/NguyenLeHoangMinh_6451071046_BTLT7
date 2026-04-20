import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';
import '../utils/app_constants.dart';

class PostController extends ChangeNotifier {
  bool _isLoading = false;
  String? _responseMessage;
  String? _responseData;
  bool _isSuccess = false;

  bool get isLoading => _isLoading;
  String? get responseMessage => _responseMessage;
  String? get responseData => _responseData;
  bool get isSuccess => _isSuccess;

  Future<void> createPost(PostModel post) async {
    _isLoading = true;
    _responseMessage = null;
    _responseData = null;
    notifyListeners();

    try {
      final url = Uri.parse(
          '${AppConstants.baseUrl}${AppConstants.postsEndpoint}');

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(post.toJson()),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        _isSuccess = true;
        _responseMessage = 'Post created successfully';
        _responseData = const JsonEncoder.withIndent('  ')
            .convert(responseBody);
      } else {
        _isSuccess = false;
        _responseMessage = 'Failed: ${response.statusCode}';
        _responseData = response.body;
      }
    } catch (e) {
      _isSuccess = false;
      _responseMessage = 'Error: $e';
      _responseData = null;
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearResponse() {
    _responseMessage = null;
    _responseData = null;
    _isSuccess = false;
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../utils/api_service.dart';

class NewsController extends ChangeNotifier {
  List<NewsModel> _newsList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<NewsModel> get newsList => _newsList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _newsList = await ApiService.fetchNews();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshNews() async {
    await loadNews();
  }
}
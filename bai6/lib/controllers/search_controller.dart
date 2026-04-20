import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/product_service.dart';

class SearchController extends ChangeNotifier {
  final ProductService _service = ProductService();

  List<Product> _results = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasSearched = false;

  List<Product> get results => _results;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasSearched => _hasSearched;

  /// Tìm kiếm sản phẩm theo keyword, gọi API với query param
  Future<void> search(String keyword) async {
    _isLoading = true;
    _errorMessage = null;
    _hasSearched = true;
    notifyListeners();

    try {
      _results = await _service.searchProducts(keyword);
    } catch (e) {
      _errorMessage = e.toString();
      _results = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    _results = [];
    _errorMessage = null;
    _hasSearched = false;
    _isLoading = false;
    notifyListeners();
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../utils/constants.dart';

class ProductService {
  final String _baseUrl = AppConstants.baseUrl;

  Future<List<Product>> searchProducts(String keyword) async {
    // Tạo URL cơ bản
    String url = '$_baseUrl/products';

    if (keyword.trim().isNotEmpty) {
      url += '?search=${keyword.trim()}';
    }

    print('Đang gọi API: $url');

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Tìm kiếm thất bại (${response.statusCode})');
    }
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';
import '../utils/api_constants.dart';

class ProductController {
  /// Gọi GET API lấy 1 sản phẩm theo id
  /// Parse JSON object → Product model
  Future<Product> fetchProduct(int id) async {
    final response = await http.get(Uri.parse(ApiConstants.productUrl(id)));

    if (response.statusCode == 200) {
      return Product.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Lỗi server: ${response.statusCode}');
    }
  }
}
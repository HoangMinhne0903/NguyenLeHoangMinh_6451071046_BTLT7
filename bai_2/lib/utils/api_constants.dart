class ApiConstants {
  ApiConstants._();
  static const String baseUrl = 'https://fakestoreapi.com';
  static String productUrl(int id) => '$baseUrl/products/$id';
}
import 'package:flutter/material.dart';
import '../views/product_detail_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Detail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      // Hiển thị chi tiết sản phẩm có id = 1
      home: const ProductDetailScreen(productId: 1),
    );
  }
}
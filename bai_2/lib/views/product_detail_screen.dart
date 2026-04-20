import 'package:flutter/material.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _controller = ProductController();
  late Future<Product> _futureProduct;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() => setState(() {
    _futureProduct = _controller.fetchProduct(widget.productId);
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi Tiết Sản Phẩm'),
        actions: [IconButton(icon: const Icon(Icons.refresh), onPressed: _load)],
      ),
      body: FutureBuilder<Product>(
        future: _futureProduct,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }
          if (snapshot.hasError) {
            return ErrorDisplayWidget(
              message: snapshot.error.toString().replaceFirst('Exception: ', ''),
              onRetry: _load,
            );
          }
          final p = snapshot.data!;
          return _buildDetail(p);
        },
      ),
    );
  }

  Widget _buildDetail(Product p) {
    return SingleChildScrollView(
      child: Column(


        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 10),

          const Text(
            'MSSV: 6451071046',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const Text(
            'Tên: Nguyễn Lê Hoàng Minh',
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 10),

          // Ảnh sản phẩm
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: const EdgeInsets.all(24),
            child: Image.network(
              p.image,
              height: 220,
              fit: BoxFit.contain,
              loadingBuilder: (_, child, progress) =>
              progress == null ? child : const Center(child: CircularProgressIndicator()),
              errorBuilder: (_, __, ___) =>
              const Icon(Icons.broken_image, size: 80, color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.indigo.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    p.category.toUpperCase(),
                    style: TextStyle(fontSize: 11, color: Colors.indigo.shade700,
                        fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 10),
                // Title
                Text(p.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                // Price
                Text(
                  '\$${p.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold, color: Colors.indigo),
                ),
                const SizedBox(height: 8),
                // Rating
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text('${p.rating}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 4),
                    Text('(${p.ratingCount} đánh giá)',
                        style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
                const Divider(height: 28),
                // Description
                const Text('Mô tả sản phẩm',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 8),
                Text(p.description,
                    style: const TextStyle(fontSize: 14, color: Colors.black87, height: 1.5)),
                const SizedBox(height: 24),
                // Nút thêm vào giỏ
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: const Text('Thêm vào giỏ hàng'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
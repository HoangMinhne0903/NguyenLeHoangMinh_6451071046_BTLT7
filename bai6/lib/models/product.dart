class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String avatar;
  final String createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.avatar,
    required this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0,
      avatar: json['avatar']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
    );
  }
}
class Product {
  final String id;
  final String name;
  final double price;
  final double discount;
  final String imageUrl;
  final String category;
  final String description;
  final String unit;
  final bool isPopular;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.discount,
    required this.imageUrl,
    required this.category,
    this.description = '',
    this.unit = '',
    this.isPopular = false,
  });

  double get discountedPrice => price - (price * (discount / 100));

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      price: (json['price'] as num? ?? 0).toDouble(),
      discount: (json['discount'] as num? ?? 0).toDouble(),
      imageUrl: json['imageUrl'] as String? ?? '',
      category: json['category'] as String? ?? '',
      description: json['description'] as String? ?? '',
      unit: json['unit'] as String? ?? '',
      isPopular: json['isPopular'] as bool? ?? false,
    );
  }
}

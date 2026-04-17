import '../core/utils/image_url_helper.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String category;
  final double rating;
  final int reviews;
  final bool isPremium;

  Product({
    required this.id,
    required this.name,
    required String image,
    required this.price,
    required this.category,
    this.rating = 4.5,
    this.reviews = 120,
    this.isPremium = false,
  }) : image = ImageUrlHelper.upgrade(image);

  factory Product.fromApiJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['title'],
      image: json['image'],
      price: (json['price'] * 80).roundToDouble(),
      category: json['category'],
      rating: (json['rating']?['rate'] ?? 4.0).toDouble(),
      reviews: 100,
      isPremium: (json['isPremium'] ?? false) as bool,
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? image,
    double? price,
    String? category,
    double? rating,
    int? reviews,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      price: price ?? this.price,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
    );
  }
}

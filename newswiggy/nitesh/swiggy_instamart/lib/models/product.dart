class Product {
  final String id;
  final String name;
  final String description;
  final String unit;
  final double price;
  final double mrp;
  final String imageUrl;
  final String categoryId;
  final double rating;
  final int reviewCount;
  final int deliveryTimeMin;
  final int deliveryTimeMax;
  final bool isVeg;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.unit,
    required this.price,
    required this.mrp,
    required this.imageUrl,
    required this.categoryId,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.deliveryTimeMin = 15,
    this.deliveryTimeMax = 30,
    this.isVeg = true,
  });

  double get discountPercent => ((mrp - price) / mrp * 100).roundToDouble();

  String get discountString => '${discountPercent.round()}% OFF';

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    description: json['description'],
    unit: json['unit'],
    price: double.parse(json['price'].toString()),
    mrp: double.parse(json['mrp'].toString()),
    imageUrl: json['imageUrl'],
    categoryId: json['categoryId'],
    rating: double.parse(json['rating'].toString()),
    reviewCount: json['reviewCount'],
    deliveryTimeMin: json['deliveryTimeMin'],
    deliveryTimeMax: json['deliveryTimeMax'],
    isVeg: json['isVeg'],
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'unit': unit,
    'price': price,
    'mrp': mrp,
    'imageUrl': imageUrl,
    'categoryId': categoryId,
    'rating': rating,
    'reviewCount': reviewCount,
    'deliveryTimeMin': deliveryTimeMin,
    'deliveryTimeMax': deliveryTimeMax,
    'isVeg': isVeg,
  };
}

extension DoubleRounding on double {
  double roundToDouble() => double.parse(toStringAsFixed(1));
}


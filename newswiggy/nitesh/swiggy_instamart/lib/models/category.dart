
import 'dart:ui' as ui;

class Category {
  final String id;
  final String name;
  final String imageUrl;
  final String bannerUrl;
  final ui.Color color;


  Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.bannerUrl,
    required this.color,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'],
    name: json['name'],
    imageUrl: json['imageUrl'],
    bannerUrl: json['bannerUrl'],
    color: ui.Color(int.parse('FF${json['color']}', radix: 16)),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'imageUrl': imageUrl,
    'bannerUrl': bannerUrl,
'color': '${(color.r * 255.0).round().clamp(0, 255).toRadixString(16).padLeft(2, '0').toUpperCase()}${(color.g * 255.0).round().clamp(0, 255).toRadixString(16).padLeft(2, '0').toUpperCase()}${(color.b * 255.0).round().clamp(0, 255).toRadixString(16).padLeft(2, '0').toUpperCase()}',
  };
}


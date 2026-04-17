import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/banner_offer.dart';
import '../models/category.dart';
import '../models/product.dart';

final catalogServiceProvider = Provider<CatalogService>((ref) {
  return const CatalogService();
});

class CatalogService {
  const CatalogService();

  Future<List<Product>> loadProducts() async {
    final raw = await rootBundle.loadString('assets/data/products.json');
    final decoded = jsonDecode(raw) as List<dynamic>;

    return decoded
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  List<Category> buildCategories() {
    return const [
      Category(
        id: 'fruits',
        title: 'Fruits',
        subtitle: 'Sweet picks',
        emoji: '🍎',
        accentColorValue: 0xFFFFE6D8,
        highlightColorValue: 0xFFFF9E6D,
      ),
      Category(
        id: 'vegetables',
        title: 'Vegetables',
        subtitle: 'Farm fresh',
        emoji: '🥬',
        accentColorValue: 0xFFE2F7E9,
        highlightColorValue: 0xFF58B56A,
      ),
      Category(
        id: 'dairy',
        title: 'Dairy',
        subtitle: 'Daily needs',
        emoji: '🥛',
        accentColorValue: 0xFFE6F4FF,
        highlightColorValue: 0xFF52A7FF,
      ),
      Category(
        id: 'snacks',
        title: 'Snacks',
        subtitle: 'Crunch time',
        emoji: '🍪',
        accentColorValue: 0xFFFFF1D6,
        highlightColorValue: 0xFFF1B24A,
      ),
      Category(
        id: 'beverages',
        title: 'Beverages',
        subtitle: 'Sip easy',
        emoji: '🥤',
        accentColorValue: 0xFFFFE4E6,
        highlightColorValue: 0xFFE66D7D,
      ),
      Category(
        id: 'bakery',
        title: 'Bakery',
        subtitle: 'Fresh bakes',
        emoji: '🥐',
        accentColorValue: 0xFFF8E8D9,
        highlightColorValue: 0xFFCB8B48,
      ),
      Category(
        id: 'personal-care',
        title: 'Personal Care',
        subtitle: 'Self care',
        emoji: '🧴',
        accentColorValue: 0xFFE8EBFF,
        highlightColorValue: 0xFF7382FF,
      ),
      Category(
        id: 'frozen',
        title: 'Frozen',
        subtitle: 'Chill zone',
        emoji: '🧊',
        accentColorValue: 0xFFE4F7FF,
        highlightColorValue: 0xFF53C3E0,
      ),
    ];
  }

  List<BannerOffer> buildBanners() {
    return const [
      BannerOffer(
        id: 'banner_1',
        title: 'Free delivery\non first 3 orders',
        subtitle: 'Fresh picks in 10 mins from your nearest dark store.',
        badge: 'NEW USER',
        cta: 'Unlock now',
        startColorValue: 0xFF0F8D66,
        endColorValue: 0xFF16B67B,
      ),
      BannerOffer(
        id: 'banner_2',
        title: 'Up to 40% off\non home essentials',
        subtitle: 'Stock your shelves with cleaner, softer, smarter basics.',
        badge: 'MEGA SAVER',
        cta: 'See deals',
        startColorValue: 0xFF7557D9,
        endColorValue: 0xFF9A79FF,
      ),
      BannerOffer(
        id: 'banner_3',
        title: 'Breakfast fix\nstarts at ₹49',
        subtitle: 'Bakery, dairy, fruits, and ready-to-eat morning picks.',
        badge: 'LIMITED',
        cta: 'Shop now',
        startColorValue: 0xFFFC8019,
        endColorValue: 0xFFFFB347,
      ),
    ];
  }
}

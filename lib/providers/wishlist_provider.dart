import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class WishlistProvider with ChangeNotifier {
  final List<Product> _items = [];
  List<Product> get items => _items;

  void toggleWishlist(Product product) {
    final index = _items.indexWhere((item) => item.id == product.id);
    if (index != -1) {
      _items.removeAt(index);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }

  bool isInWishlist(String productId) =>
      _items.any((item) => item.id == productId);

  void clearWishlist() {
    _items.clear();
    notifyListeners();
  }
}

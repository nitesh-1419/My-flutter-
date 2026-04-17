import 'package:flutter/foundation.dart';
import '../models/product_model.dart';

class CartProvider with ChangeNotifier {
  final Map<String, int> _items = {};

  Map<String, int> get items => _items;
  int get itemCount => _items.values.fold(0, (sum, count) => sum + count);
  double get totalPrice {
    return _items.entries.fold(0.0, (sum, entry) {
      // Mock price fetch
      return sum + (100 * entry.value);
    });
  }

  double totalPriceFor(Iterable<Product> products) {
    final priceByProductId = {
      for (final product in products) product.id: product.price,
    };

    return _items.entries.fold(
      0.0,
      (sum, entry) => sum + ((priceByProductId[entry.key] ?? 0) * entry.value),
    );
  }

  void addToCart(String productId) {
    _items[productId] = (_items[productId] ?? 0) + 1;
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity > 0) {
      _items[productId] = quantity;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

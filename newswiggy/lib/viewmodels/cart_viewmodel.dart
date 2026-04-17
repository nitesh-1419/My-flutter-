import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newswiggy/models/cart_item.dart';
import 'package:newswiggy/models/product.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(Product product) {
    final existingIndex = state.indexWhere((item) => item.product.id == product.id);
    if (existingIndex != -1) {
      state = [
        for (int i = 0; i < state.length; i++)
          if (i == existingIndex)
            state[i].copyWith(quantity: state[i].quantity + 1)
          else
            state[i]
      ];
    } else {
      state = [...state, CartItem(product: product)];
    }
  }

  void removeFromCart(String productId) {
    final existingIndex = state.indexWhere((item) => item.product.id == productId);
    if (existingIndex != -1) {
      if (state[existingIndex].quantity > 1) {
        state = [
          for (int i = 0; i < state.length; i++)
            if (i == existingIndex)
              state[i].copyWith(quantity: state[i].quantity - 1)
            else
              state[i]
        ];
      } else {
        state = state.where((item) => item.product.id != productId).toList();
      }
    }
  }

  void clearCart() {
    state = [];
  }

  double get subtotal => state.fold(0, (sum, item) => sum + item.totalPrice);
  
  double get total => subtotal > 0 ? subtotal + 15 + 2 : 0; // Fees applied if cart not empty

  int get totalItems => state.fold(0, (sum, item) => sum + item.quantity);
}
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/cart_item.dart';
import '../models/order.dart';

final orderServiceProvider = Provider<OrderService>((ref) {
  return const OrderService();
});

class OrderService {
  const OrderService();

  Future<OrderModel> placeOrder({
    required List<CartItem> items,
    required String addressTitle,
    required String addressLine,
    required String paymentMethod,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1800));

    final rawSubtotal = items.fold<double>(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
    final discountedSubtotal = items.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );
    final savings = rawSubtotal - discountedSubtotal;
    const promoDiscount = 0.0;
    final deliveryFee = items.isEmpty ? 0.0 : 15.0;
    final platformFee = items.isEmpty ? 0.0 : 2.0;
    final total =
        discountedSubtotal - promoDiscount + deliveryFee + platformFee;

    return OrderModel(
      id: '#IM${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: items,
      addressTitle: addressTitle,
      addressLine: addressLine,
      paymentMethod: paymentMethod,
      subtotal: discountedSubtotal,
      savings: savings,
      promoDiscount: promoDiscount,
      deliveryFee: deliveryFee,
      platformFee: platformFee,
      total: total,
      placedAt: DateTime.now(),
    );
  }
}

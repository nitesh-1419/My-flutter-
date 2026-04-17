import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/order.dart';
import '../models/cart_item.dart';
import '../services/order_service.dart';

final orderViewModelProvider =
    StateNotifierProvider<OrderViewModel, OrderState>((ref) {
  return OrderViewModel(ref.read(orderServiceProvider));
});

class OrderState {
  const OrderState({
    this.activeOrder,
    this.isPlacingOrder = false,
    this.errorMessage,
  });

  final OrderModel? activeOrder;
  final bool isPlacingOrder;
  final String? errorMessage;

  OrderState copyWith({
    OrderModel? activeOrder,
    bool? isPlacingOrder,
    String? errorMessage,
    bool clearError = false,
  }) {
    return OrderState(
      activeOrder: activeOrder ?? this.activeOrder,
      isPlacingOrder: isPlacingOrder ?? this.isPlacingOrder,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

class OrderViewModel extends StateNotifier<OrderState> {
  OrderViewModel(this._orderService) : super(const OrderState());

  final OrderService _orderService;

  Future<OrderModel?> placeOrder({
    required List<CartItem> items,
    required String addressTitle,
    required String addressLine,
    required String paymentMethod,
  }) async {
    if (items.isEmpty) {
      state = state.copyWith(
        errorMessage: 'Your cart is empty.',
      );
      return null;
    }

    state = state.copyWith(
      isPlacingOrder: true,
      clearError: true,
    );

    try {
      final order = await _orderService.placeOrder(
        items: items,
        addressTitle: addressTitle,
        addressLine: addressLine,
        paymentMethod: paymentMethod,
      );

      state = state.copyWith(
        activeOrder: order,
        isPlacingOrder: false,
        clearError: true,
      );

      return order;
    } catch (_) {
      state = state.copyWith(
        isPlacingOrder: false,
        errorMessage: 'Checkout failed. Please try again.',
      );
      return null;
    }
  }

  void clearActiveOrder() {
    state = state.copyWith(
      activeOrder: null,
      clearError: true,
    );
  }
}

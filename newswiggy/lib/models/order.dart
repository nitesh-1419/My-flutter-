import 'cart_item.dart';

class OrderModel {
  final String id;
  final List<CartItem> items;
  final String addressTitle;
  final String addressLine;
  final String paymentMethod;
  final double subtotal;
  final double savings;
  final double promoDiscount;
  final double deliveryFee;
  final double platformFee;
  final double total;
  final DateTime placedAt;

  OrderModel({
    required this.id,
    required this.items,
    required this.addressTitle,
    required this.addressLine,
    required this.paymentMethod,
    required this.subtotal,
    required this.savings,
    required this.promoDiscount,
    required this.deliveryFee,
    required this.platformFee,
    required this.total,
    required this.placedAt,
  });

  double get totalAmount => total;

  DateTime get dateTime => placedAt;
}

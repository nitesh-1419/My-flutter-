import 'cart_item.dart';

class Order {
  final String id;
  final String orderNumber;
  final double total;
  final List<CartItem> items;
  final String deliveryAddress;
  final String status;
  final DateTime placedAt;
  final DateTime? deliveredAt;
  final int deliveryTimeMin;
  final int deliveryTimeMax;

  Order({
    required this.id,
    required this.orderNumber,
    required this.total,
    required this.items,
    required this.deliveryAddress,
    required this.status,
    required this.placedAt,
    this.deliveredAt,
    required this.deliveryTimeMin,
    required this.deliveryTimeMax,
  });

  String get statusDisplay {
    switch (status) {
      case 'confirmed':
        return 'Confirmed';
      case 'picked':
        return 'Out for Delivery';
      case 'delivered':
        return 'Delivered';
      default:
        return 'Preparing';
    }
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'orderNumber': orderNumber,
    'total': total,
    'items': items.map((e) => e.toJson()).toList(),
    'deliveryAddress': deliveryAddress,
    'status': status,
    'placedAt': placedAt.toIso8601String(),
    'deliveredAt': deliveredAt?.toIso8601String(),
    'deliveryTimeMin': deliveryTimeMin,
    'deliveryTimeMax': deliveryTimeMax,
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'],
    orderNumber: json['orderNumber'],
    total: double.parse(json['total'].toString()),
    items: (json['items'] as List).map((e) => CartItem.fromJson(e)).toList(),
    deliveryAddress: json['deliveryAddress'],
    status: json['status'],
    placedAt: DateTime.parse(json['placedAt']),
    deliveredAt: json['deliveredAt'] != null ? DateTime.parse(json['deliveredAt']) : null,
    deliveryTimeMin: json['deliveryTimeMin'],
    deliveryTimeMax: json['deliveryTimeMax'],
  );
}


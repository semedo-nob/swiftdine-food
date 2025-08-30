import 'cart_item.dart';

enum OrderStatus {
  pending,
  cooking,
  ready,
  outForDelivery,
  delivered,
  canceled,
}

enum OrderType { dineIn, pickup, delivery }

class Order {
  final String id;
  final List<CartItem> items;
  final OrderType type;
  OrderStatus status;
  final DateTime createdAt;
  DateTime? updatedAt;
  final String? assignedRiderId;
  final String customerName;
  final String customerPhone;
  final String? deliveryAddress;
  final double total;
  final double subtotal;
  final double tax;
  final double deliveryFee;
  final String? notes;
  final DateTime? estimatedDeliveryTime;
  final Map<String, dynamic>? location;

  Order({
    required this.id,
    required this.items,
    required this.type,
    this.status = OrderStatus.pending,
    required this.createdAt,
    this.updatedAt,
    this.assignedRiderId,
    required this.customerName,
    required this.customerPhone,
    this.deliveryAddress,
    required this.total,
    required this.subtotal,
    required this.tax,
    required this.deliveryFee,
    this.notes,
    this.estimatedDeliveryTime,
    this.location,
  });
}

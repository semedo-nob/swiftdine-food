import 'package:flutter/material.dart';
import '../models/order.dart';
import '../data/orders.dart';
import '../models/user.dart'; // Mock data

class OrderProvider extends ChangeNotifier {
  List<Order> _orders = mockOrders; // From data/orders.dart

  List<Order> get orders => _orders;

  Stream<List<Order>> streamOrdersForRole(UserRole role, String? userId) {
    // Mock stream; replace with Firestore
    return Stream.value(
      _orders.where((o) {
        if (role == UserRole.kitchen) {
          return [OrderStatus.pending, OrderStatus.cooking].contains(o.status);
        } else if (role == UserRole.rider) {
          return [
                OrderStatus.ready,
                OrderStatus.outForDelivery,
              ].contains(o.status) &&
              (o.assignedRiderId == null || o.assignedRiderId == userId);
        } else {
          return o.customerName == 'John Customer'; // Mock customer filter
        }
      }).toList(),
    );
  }

  Future<void> startCooking(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        type: _orders[index].type,
        status: OrderStatus.cooking,
        createdAt: _orders[index].createdAt,
        updatedAt: DateTime.now(),
        customerName: _orders[index].customerName,
        customerPhone: _orders[index].customerPhone,
        total: _orders[index].total,
        subtotal: _orders[index].subtotal,
        tax: _orders[index].tax,
        deliveryFee: _orders[index].deliveryFee,
        notes: _orders[index].notes,
      );
      notifyListeners();
    }
  }

  Future<void> markReady(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        type: _orders[index].type,
        status: OrderStatus.ready,
        createdAt: _orders[index].createdAt,
        updatedAt: DateTime.now(),
        customerName: _orders[index].customerName,
        customerPhone: _orders[index].customerPhone,
        total: _orders[index].total,
        subtotal: _orders[index].subtotal,
        tax: _orders[index].tax,
        deliveryFee: _orders[index].deliveryFee,
        notes: _orders[index].notes,
      );
      notifyListeners();
    }
  }

  Future<void> assignRider(String orderId, String riderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        type: _orders[index].type,
        status: OrderStatus.outForDelivery,
        createdAt: _orders[index].createdAt,
        updatedAt: DateTime.now(),
        assignedRiderId: riderId,
        customerName: _orders[index].customerName,
        customerPhone: _orders[index].customerPhone,
        total: _orders[index].total,
        subtotal: _orders[index].subtotal,
        tax: _orders[index].tax,
        deliveryFee: _orders[index].deliveryFee,
        notes: _orders[index].notes,
      );
      notifyListeners();
    }
  }

  Future<void> markDelivered(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        items: _orders[index].items,
        type: _orders[index].type,
        status: OrderStatus.delivered,
        createdAt: _orders[index].createdAt,
        updatedAt: DateTime.now(),
        assignedRiderId: _orders[index].assignedRiderId,
        customerName: _orders[index].customerName,
        customerPhone: _orders[index].customerPhone,
        total: _orders[index].total,
        subtotal: _orders[index].subtotal,
        tax: _orders[index].tax,
        deliveryFee: _orders[index].deliveryFee,
        notes: _orders[index].notes,
      );
      notifyListeners();
    }
  }
}

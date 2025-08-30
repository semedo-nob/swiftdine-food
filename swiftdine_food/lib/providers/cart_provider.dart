import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/menu_item.dart';
import '../models/order.dart';

class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = true;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  CartProvider() {
    loadCart();
  }

  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString('cart');
      if (cartJson != null) {
        // Mock implementation; replace with proper deserialization
        _items = []; // TODO: Parse cart from JSON
      }
    } catch (e) {
      print('Error loading cart: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addItem(MenuItem menuItem, {String? specialInstructions}) async {
    final id = 'cart-${DateTime.now().millisecondsSinceEpoch}';
    _items.add(
      CartItem(
        id: id,
        menuItem: menuItem,
        quantity: 1,
        specialInstructions: specialInstructions,
      ),
    );
    await _saveCart();
    notifyListeners();
  }

  Future<void> updateQuantity(String itemId, int quantity) async {
    if (quantity <= 0) {
      _items.removeWhere((item) => item.id == itemId);
    } else {
      final index = _items.indexWhere((item) => item.id == itemId);
      if (index != -1) {
        _items[index] = CartItem(
          id: _items[index].id,
          menuItem: _items[index].menuItem,
          quantity: quantity,
          specialInstructions: _items[index].specialInstructions,
        );
      }
    }
    await _saveCart();
    notifyListeners();
  }

  Future<void> removeItem(String itemId) async {
    _items.removeWhere((item) => item.id == itemId);
    await _saveCart();
    notifyListeners();
  }

  Future<void> clearCart() async {
    _items = [];
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart');
    notifyListeners();
  }

  double getSubtotal() {
    return _items.fold(
      0,
      (total, item) => total + (item.menuItem.price * item.quantity),
    );
  }

  double getTax() {
    return getSubtotal() * 0.16; // 16% VAT
  }

  double getDeliveryFee() {
    return getSubtotal() > 1000 ? 0 : 150; // Free over KES 1000
  }

  double getTotalPrice() {
    return getSubtotal() + getTax() + getDeliveryFee();
  }

  int getItemCount() {
    return _items.fold(0, (total, item) => total + item.quantity);
  }

  Future<Order> createOrder(
    OrderType orderType,
    String? deliveryAddress,
  ) async {
    final order = Order(
      id: 'order-${DateTime.now().millisecondsSinceEpoch}',
      items: List.from(_items),
      type: orderType,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      customerName: 'John Customer', // TODO: Get from auth
      customerPhone: '+254712345678',
      deliveryAddress: deliveryAddress,
      subtotal: getSubtotal(),
      tax: getTax(),
      deliveryFee: getDeliveryFee(),
      total: getTotalPrice(),
      estimatedDeliveryTime: DateTime.now().add(const Duration(minutes: 30)),
    );
    await clearCart();
    return order;
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    // Mock implementation; replace with proper serialization
    await prefs.setString('cart', 'mock-cart-data');
  }
}

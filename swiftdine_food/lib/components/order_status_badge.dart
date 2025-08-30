import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/order.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;
  final String size;

  const OrderStatusBadge({
    super.key,
    required this.status,
    this.size = 'medium',
  });

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig(status);
    final sizeStyles = _getSizeStyles(size);

    return Container(
      padding: sizeStyles['padding'] as EdgeInsets,
      decoration: BoxDecoration(
        color: config['color'] as Color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            config['icon'] as String,
            style: TextStyle(fontSize: sizeStyles['iconSize'] as double),
          ),
          const SizedBox(width: 4),
          Text(
            config['text'] as String,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: sizeStyles['textSize'] as double,
            ),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getStatusConfig(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return {'color': AppColors.pending, 'text': 'Pending', 'icon': '⏳'};
      case OrderStatus.cooking:
        return {'color': AppColors.cooking, 'text': 'Cooking', 'icon': '👨‍🍳'};
      case OrderStatus.ready:
        return {'color': AppColors.ready, 'text': 'Ready', 'icon': '✅'};
      case OrderStatus.outForDelivery:
        return {
          'color': AppColors.cooking,
          'text': 'Out for Delivery',
          'icon': '🚗',
        };
      case OrderStatus.delivered:
        return {
          'color': AppColors.delivered,
          'text': 'Delivered',
          'icon': '📦',
        };
      case OrderStatus.canceled:
        return {'color': AppColors.canceled, 'text': 'Canceled', 'icon': '❌'};
      default:
        return {'color': AppColors.neutralGray, 'text': 'Unknown', 'icon': '❓'};
    }
  }

  Map<String, dynamic> _getSizeStyles(String size) {
    switch (size) {
      case 'small':
        return {
          'padding': const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          'iconSize': 10.0,
          'textSize': 10.0,
        };
      case 'large':
        return {
          'padding': const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          'iconSize': 16.0,
          'textSize': 16.0,
        };
      default:
        return {
          'padding': const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          'iconSize': 12.0,
          'textSize': 12.0,
        };
    }
  }
}

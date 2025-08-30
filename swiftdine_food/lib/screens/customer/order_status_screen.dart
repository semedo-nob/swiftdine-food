import 'package:flutter/material.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:swiftdine_food/components/order_status_badge.dart';

class OrderStatusScreen extends StatelessWidget {
  const OrderStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Order order = ModalRoute.of(context)!.settings.arguments as Order;

    final steps = [
      {
        'status': OrderStatus.pending,
        'title': 'Order Placed',
        'subtitle': 'We’ve received your order',
      },
      {
        'status': OrderStatus.cooking,
        'title': 'Cooking',
        'subtitle': 'Your food is being prepared',
      },
      {
        'status': OrderStatus.ready,
        'title': 'Ready',
        'subtitle': 'Your order is ready for pickup/delivery',
      },
      if (order.type == OrderType.delivery)
        {
          'status': OrderStatus.outForDelivery,
          'title': 'Out for Delivery',
          'subtitle': 'Your order is on the way',
        },
      {
        'status': OrderStatus.delivered,
        'title': 'Delivered',
        'subtitle': 'Enjoy your meal!',
      },
    ];

    final currentStepIndex = steps.indexWhere(
      (step) => step['status'] == order.status,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.id.substring(order.id.length - 6)}'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Status',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              OrderStatusBadge(status: order.status),
              const SizedBox(height: 16),
              Stepper(
                physics: const NeverScrollableScrollPhysics(),
                currentStep: currentStepIndex,
                controlsBuilder: (context, details) => const SizedBox.shrink(),
                steps:
                    steps.asMap().entries.map((entry) {
                      final index = entry.key;
                      final step = entry.value;
                      return Step(
                        title: Text(step['title'] as String),
                        subtitle: Text(step['subtitle'] as String),
                        state:
                            index < currentStepIndex
                                ? StepState.complete
                                : index == currentStepIndex
                                ? StepState.indexed
                                : StepState.disabled,
                        isActive: index <= currentStepIndex,
                        content: const SizedBox.shrink(),
                      );
                    }).toList(),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Details',
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 12),
                      ...order.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${item.quantity}x ${item.menuItem.name}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                'KES ${(item.menuItem.price * item.quantity).toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (order.notes != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Notes: ${order.notes}',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontStyle: FontStyle.italic),
                        ),
                      ],
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'KES ${order.total.toStringAsFixed(0)}',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.tomatoRed,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (order.estimatedDeliveryTime != null)
                Text(
                  'Estimated Delivery: ${_formatTime(order.estimatedDeliveryTime!)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: ElevatedButton(
          onPressed:
              () => Navigator.pushNamed(
                context,
                '/customer/receipt',
                arguments: order,
              ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.tomatoRed,
            foregroundColor: Colors.white,
          ),
          child: const Text('View Receipt'),
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}

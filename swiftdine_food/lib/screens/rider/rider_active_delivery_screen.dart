import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/order_status_badge.dart';
import '../../constants/app_colors.dart';
import '../../models/order.dart';
import '../../providers/order_provider.dart';
import '../../widgets/custom_button.dart';

class RiderActiveDeliveryScreen extends StatelessWidget {
  final Order order;

  const RiderActiveDeliveryScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.read<OrderProvider>();

    final steps = [
      {
        'status': OrderStatus.ready,
        'title': 'Order Ready',
        'subtitle': 'Pick up the order',
      },
      {
        'status': OrderStatus.outForDelivery,
        'title': 'Out for Delivery',
        'subtitle': 'On the way to customer',
      },
      {
        'status': OrderStatus.delivered,
        'title': 'Delivered',
        'subtitle': 'Order delivered successfully',
      },
    ];

    final currentStepIndex = steps.indexWhere(
      (step) => step['status'] == order.status,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Delivery #${order.id.substring(order.id.length - 6)}'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Delivery Status',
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
                      Text(
                        'Customer: ${order.customerName}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        'Phone: ${order.customerPhone}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      if (order.deliveryAddress != null)
                        Text(
                          'Address: ${order.deliveryAddress}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      const SizedBox(height: 16),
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
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomButton(
              text: 'Call Customer',
              color: AppColors.basilGreen,
              onPressed: () {
                // TODO: Implement phone call functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Calling customer...')),
                );
              },
            ),
            if (order.status == OrderStatus.outForDelivery)
              CustomButton(
                text: 'Mark Delivered',
                color: AppColors.tomatoRed,
                onPressed: () {
                  orderProvider.markDelivered(order.id);
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
    );
  }
}

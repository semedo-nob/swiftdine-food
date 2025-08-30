import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/components/order_status_badge.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:swiftdine_food/providers/order_provider.dart';
import 'package:swiftdine_food/widgets/custom_button.dart';

class KitchenOrderDetailScreen extends StatelessWidget {
  const KitchenOrderDetailScreen({super.key, required Order order});

  @override
  Widget build(BuildContext context) {
    final Order order = ModalRoute.of(context)!.settings.arguments as Order;
    final orderProvider = context.read<OrderProvider>();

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
                'Order Details',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              OrderStatusBadge(status: order.status),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                      Text(
                        'Items',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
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
            if (order.status == OrderStatus.pending)
              CustomButton(
                text: 'Start Cooking',
                color: AppColors.cooking,
                onPressed: () {
                  orderProvider.startCooking(order.id);
                  Navigator.pop(context);
                },
              ),
            if (order.status == OrderStatus.cooking)
              CustomButton(
                text: 'Mark Ready',
                color: AppColors.ready,
                onPressed: () {
                  orderProvider.markReady(order.id);
                  Navigator.pop(context);
                },
              ),
          ],
        ),
      ),
    );
  }
}

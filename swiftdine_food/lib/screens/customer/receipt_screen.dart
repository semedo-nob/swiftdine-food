import 'package:flutter/material.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:swiftdine_food/widgets/custom_button.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Order order = ModalRoute.of(context)!.settings.arguments as Order;

    return Scaffold(
      appBar: AppBar(
        title: Text('Receipt #${order.id.substring(order.id.length - 6)}'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Receipt',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'SwiftDine',
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontFamily: 'Lora'),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Order #${order.id.substring(order.id.length - 6)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        'Date: ${_formatDateTime(order.createdAt)}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const Divider(height: 24),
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
                      _buildSummaryRow(context, 'Subtotal', order.subtotal),
                      _buildSummaryRow(context, 'Tax (16%)', order.tax),
                      if (order.type == OrderType.delivery)
                        _buildSummaryRow(
                          context,
                          'Delivery Fee',
                          order.deliveryFee,
                        ),
                      const Divider(height: 24),
                      _buildSummaryRow(
                        context,
                        'Total',
                        order.total,
                        isTotal: true,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Customer: ${order.customerName}',
                        style: Theme.of(context).textTheme.bodyMedium,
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
        child: CustomButton(
          text: 'Download PDF',
          onPressed: () {
            // TODO: Implement pdf_generator.dart
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('PDF download not implemented yet')),
            );
          },
        ),
      ),
    );
  }

  String _formatDateTime(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    double value, {
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 14,
            ),
          ),
          Text(
            value == 0 ? 'Free' : 'KES ${value.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              fontSize: isTotal ? 18 : 14,
              color: isTotal ? AppColors.tomatoRed : AppColors.neutralGray,
            ),
          ),
        ],
      ),
    );
  }
}

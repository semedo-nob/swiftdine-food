import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/cart_provider.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:swiftdine_food/widgets/custom_button.dart';
import 'package:swiftdine_food/widgets/custom_text_field.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  _CheckoutScreenState createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _addressController = TextEditingController(
    text: '123 Nairobi St, Kenya',
  );
  final _notesController = TextEditingController();
  OrderType _selectedOrderType = OrderType.delivery;

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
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
              // Order Type
              Text(
                'Order Type',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildOrderTypeChip(context, OrderType.delivery, 'Delivery'),
                  const SizedBox(width: 8),
                  _buildOrderTypeChip(context, OrderType.pickup, 'Pickup'),
                  const SizedBox(width: 8),
                  _buildOrderTypeChip(context, OrderType.dineIn, 'Dine In'),
                ],
              ),
              const SizedBox(height: 16),
              // Delivery Address
              if (_selectedOrderType == OrderType.delivery)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Delivery Address',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    CustomTextField(
                      controller: _addressController,
                      label: 'Address',
                      icon: Icons.location_pin,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a delivery address';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              // Order Notes
              const SizedBox(height: 16),
              Text(
                'Additional Notes',
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              CustomTextField(
                controller: _notesController,
                label: 'Special Instructions',
                icon: Icons.note,
              ),
              // Order Summary
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order Summary',
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 12),
                      ...cartProvider.items.map(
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
                      const Divider(height: 24),
                      _buildSummaryRow(
                        context,
                        'Subtotal',
                        cartProvider.getSubtotal(),
                      ),
                      _buildSummaryRow(
                        context,
                        'Tax (16%)',
                        cartProvider.getTax(),
                      ),
                      if (_selectedOrderType == OrderType.delivery)
                        _buildSummaryRow(
                          context,
                          'Delivery Fee',
                          cartProvider.getDeliveryFee(),
                        ),
                      const Divider(height: 24),
                      _buildSummaryRow(
                        context,
                        'Total',
                        cartProvider.getTotalPrice(),
                        isTotal: true,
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
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.softCream)),
        ),
        child: CustomButton(
          text:
              'Confirm Order • KES ${cartProvider.getTotalPrice().toStringAsFixed(0)}',
          onPressed: () async {
            final order = await cartProvider.createOrder(
              _selectedOrderType,
              _selectedOrderType == OrderType.delivery
                  ? _addressController.text
                  : null,
            );
            Navigator.pushNamed(
              context,
              '/customer/order-status',
              arguments: order,
            );
          },
        ),
      ),
    );
  }

  Widget _buildOrderTypeChip(
    BuildContext context,
    OrderType type,
    String label,
  ) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color:
              _selectedOrderType == type ? Colors.white : AppColors.neutralGray,
        ),
      ),
      selected: _selectedOrderType == type,
      selectedColor: AppColors.tomatoRed,
      backgroundColor: Colors.white,
      onSelected: (_) => setState(() => _selectedOrderType = type),
    );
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

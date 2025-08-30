import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cart',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontFamily: 'Lora',
            color: AppColors.warmBrown,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body:
          cartProvider.items.isEmpty
              ? Center(
                child: Text(
                  'Your cart is empty',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontFamily: 'Roboto',
                    color: AppColors.warmBrown,
                  ),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: cartProvider.items.length,
                itemBuilder: (context, index) {
                  final item = cartProvider.items[index];
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Image.network(
                        item.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        item.name,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontFamily: 'Roboto',
                          color: AppColors.warmBrown,
                        ),
                      ),
                      subtitle: Text(
                        'KSh ${item.price}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontFamily: 'Roboto',
                          color: AppColors.tomatoRed,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.remove_circle,
                          color: AppColors.canceled,
                        ),
                        onPressed: () => cartProvider.removeItem(item.id),
                      ),
                    ),
                  );
                },
              ),
      bottomNavigationBar:
          cartProvider.items.isNotEmpty
              ? Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Checkout coming soon!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tomatoRed,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(fontFamily: 'Roboto'),
                  ),
                  child: Text(
                    'Checkout (KSh ${cartProvider.getTotalPrice()})',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontFamily: 'Roboto',
                      color: Colors.white,
                    ),
                  ),
                ),
              )
              : null,
    );
  }
}

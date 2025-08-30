import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/components/menu_card.dart';
import 'package:swiftdine_food/components/quick_action_card.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/auth_provider.dart';
import 'package:swiftdine_food/providers/cart_provider.dart';
import 'package:swiftdine_food/models/menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final cartProvider = context.watch<CartProvider>();

    final quickActions = [
      {
        'id': '1',
        'title': 'Order Now',
        'icon': '🍽️',
        'color': AppColors.tomatoRed,
      },
      {
        'id': '2',
        'title': 'Track Order',
        'icon': '📍',
        'color': AppColors.basilGreen,
      },
      {
        'id': '3',
        'title': 'Favorites',
        'icon': '❤️',
        'color': AppColors.saffronGold,
      },
      {
        'id': '4',
        'title': 'Offers',
        'icon': '🎉',
        'color': AppColors.warmBrown,
      },
    ];

    final featuredItems = [
      MenuItem(
        id: '1',
        name: 'Margherita Pizza',
        description: 'Classic pizza with tomato and mozzarella',
        price: 1200,
        image:
            'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=300',
        category: 'Pizza',
        isAvailable: true,
        preparationTime: 15, imageUrl: '',
      ),
      MenuItem(
        id: '2',
        name: 'Beef Burger',
        description: 'Juicy beef burger with fries',
        price: 850,
        image:
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300',
        category: 'Burgers',
        isAvailable: true,
        preparationTime: 12, imageUrl: '',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, ${authProvider.user?.name.split(' ')[0]}! 👋',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_pin,
                              size: 16,
                              color: AppColors.neutralGray,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Nairobi, Kenya',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.search,
                        color: AppColors.neutralGray,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              // Hero Banner
              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.tomatoRed,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delicious Food\nDelivered Fast',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: Colors.white, fontSize: 22),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Order from your favorite restaurants',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.tomatoRed,
                            ),
                            child: const Text('Order Now'),
                          ),
                        ],
                      ),
                    ),
                    Image.network(
                      'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=200',
                      width: 80,
                      height: 80,
                    ),
                  ],
                ),
              ),
              // Quick Actions
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Actions',
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 20),
                    ),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children:
                          quickActions
                              .map(
                                (action) => QuickActionCard(
                                  title: action['title'] as String,
                                  icon: action['icon'] as String,
                                  color: action['color'] as Color, onTap: () {  },
                                ),
                              )
                              .toList(),
                    ),
                  ],
                ),
              ),
              // Featured Items
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Featured Items',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 20),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'See All',
                            style: TextStyle(color: AppColors.tomatoRed),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            featuredItems
                                .map(
                                  (item) => Padding(
                                    padding: const EdgeInsets.only(right: 16),
                                    child: MenuCard(
                                      item: item,
                                      onAddToCart:
                                          (item) => cartProvider.addItem(item),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ],
                ),
              ),
              // Cart Summary
              if (cartProvider.getItemCount() > 0)
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.tomatoRed,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${cartProvider.getItemCount()} items in cart',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      ElevatedButton(
                        onPressed:
                            () =>
                                Navigator.pushNamed(context, '/customer/cart'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.tomatoRed,
                        ),
                        child: const Text('View Cart'),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

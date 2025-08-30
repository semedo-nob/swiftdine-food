import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/menu_card.dart';
import '../../components/quick_action_card.dart';
import '../../constants/app_colors.dart';
import '../../data/menu_data.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/cart_provider.dart';
import '../common/profile_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';

class CustomerBaseScreen extends StatefulWidget {
  const CustomerBaseScreen({super.key});

  @override
  _CustomerBaseScreenState createState() => _CustomerBaseScreenState();
}

class _CustomerBaseScreenState extends State<CustomerBaseScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;

    if (user == null || user.role != UserRole.customer) {
      return Scaffold(
        body: Center(
          child: Text(
            'Access restricted to Customer role',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      );
    }

    final screens = [
      HomeScreen(onNavigateToMenu: () => _onItemTapped(1)),
      const MenuScreen(),
      const CartScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback onNavigateToMenu;

  const HomeScreen({super.key, required this.onNavigateToMenu});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final cartProvider = context.watch<CartProvider>();
    final user = authProvider.user;

    final quickActions = [
      {
        'id': '1',
        'title': 'Order Now',
        'icon': '🍽️',
        'color': AppColors.tomatoRed,
        'onTap': onNavigateToMenu,
      },
      {
        'id': '2',
        'title': 'Favorites',
        'icon': '❤️',
        'color': AppColors.saffronGold,
        'onTap':
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Favorites coming soon!')),
            ),
      },
      {
        'id': '3',
        'title': 'Track Order',
        'icon': '📍',
        'color': AppColors.basilGreen,
        'onTap':
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Track Order coming soon!')),
            ),
      },
      {
        'id': '4',
        'title': 'Offers',
        'icon': '🎉',
        'color': AppColors.warmBrown,
        'onTap':
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Offers coming soon!')),
            ),
      },
    ];

    final featuredItems =
        allMenuItems
            .where((item) => ['mains', 'starters'].contains(item.category))
            .take(3)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SwiftDine'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search coming soon!')),
              );
            },
          ),
        ],
      ),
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
                          'Hello, ${user?.name.split(' ')[0] ?? 'Guest'} 👋',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 24),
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
                      icon: const Icon(Icons.search),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Search coming soon!')),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Promo Banner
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
                            onPressed: onNavigateToMenu,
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
                      errorBuilder:
                          (context, error, stackTrace) => const Icon(
                            Icons.broken_image,
                            color: Colors.white,
                            size: 80,
                          ),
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
                          quickActions.map((action) {
                            return QuickActionCard(
                              title: action['title'] as String,
                              icon: action['icon'] as String,
                              color: action['color'] as Color,
                              onTap: action['onTap'] as VoidCallback,
                            );
                          }).toList(),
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
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('See All coming soon!'),
                              ),
                            );
                          },
                          child: Text(
                            'See All',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              color: AppColors.tomatoRed,
                              fontWeight: FontWeight.w600,
                            ),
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
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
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

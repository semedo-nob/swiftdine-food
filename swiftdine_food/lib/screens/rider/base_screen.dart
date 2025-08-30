import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart'
    show IterableExtension; // Add this for firstWhereOrNull
import '../../constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../providers/order_provider.dart';
import '../../models/order.dart';
import 'rider_dashboard_screen.dart';
import 'rider_active_delivery_screen.dart';
import 'rider_earnings_screen.dart';

class RiderBaseScreen extends StatefulWidget {
  const RiderBaseScreen({super.key});

  @override
  _RiderBaseScreenState createState() => _RiderBaseScreenState();
}

class _RiderBaseScreenState extends State<RiderBaseScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final orderProvider = context.watch<OrderProvider>();

    // Find active delivery (outForDelivery or ready) for the current rider
    final activeDelivery = orderProvider.orders.firstWhereOrNull(
      (o) =>
          (o.status == OrderStatus.outForDelivery ||
              o.status == OrderStatus.ready) &&
          o.assignedRiderId == authProvider.user?.id,
    );

    final screens = [
      const RiderDashboardScreen(),
      activeDelivery != null
          ? RiderActiveDeliveryScreen(order: activeDelivery)
          : const RiderDashboardScreen(),
      const RiderEarningsScreen(),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.tomatoRed,
        unselectedItemColor: AppColors.neutralGray,
        backgroundColor: AppColors.softCream,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.delivery_dining,
              color:
                  activeDelivery != null
                      ? AppColors.tomatoRed
                      : AppColors.neutralGray,
            ),
            label: 'Active Delivery',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'Earnings',
          ),
        ],
      ),
    );
  }
}

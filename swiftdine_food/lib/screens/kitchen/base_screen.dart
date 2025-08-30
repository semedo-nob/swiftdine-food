import 'package:flutter/material.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/screens/kitchen/kitchen_dashboard_screen.dart';
import 'package:swiftdine_food/screens/kitchen/kitchen_orders_screen.dart';

class KitchenBaseScreen extends StatefulWidget {
  const KitchenBaseScreen({super.key});

  @override
  _KitchenBaseScreenState createState() => _KitchenBaseScreenState();
}

class _KitchenBaseScreenState extends State<KitchenBaseScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const KitchenDashboardScreen(),
    const KitchenOrdersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: AppColors.tomatoRed,
        unselectedItemColor: AppColors.neutralGray,
        backgroundColor: AppColors.softCream,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Orders'),
        ],
      ),
    );
  }
}

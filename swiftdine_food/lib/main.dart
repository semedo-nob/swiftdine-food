import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'constants/theme.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/order_provider.dart';
import 'screens/common/splash_screen.dart';
import 'screens/common/login_screen.dart';
import 'screens/common/register_screen.dart';
import 'screens/common/profile_screen.dart';
import 'package:swiftdine_food/screens/customer/base_screen.dart';
import 'screens/customer/checkout_screen.dart';
import 'screens/customer/order_status_screen.dart';
import 'screens/customer/receipt_screen.dart';
import 'screens/kitchen/base_screen.dart';
import 'screens/kitchen/kitchen_dashboard_screen.dart';
import 'screens/kitchen/kitchen_orders_screen.dart';
import 'screens/kitchen/kitchen_order_detail_screen.dart';
import 'screens/rider/base_screen.dart';
import 'screens/rider/rider_dashboard_screen.dart';
import 'screens/rider/rider_active_delivery_screen.dart';
import 'screens/rider/rider_earnings_screen.dart';
import 'models/order.dart';

void main() {
  runApp(const SwiftDineApp());
}

class SwiftDineApp extends StatelessWidget {
  const SwiftDineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SwiftDine',
        theme: AppTheme.theme,
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/customer/base': (context) => const CustomerBaseScreen(),
          '/customer/checkout': (context) => const CheckoutScreen(),
          '/customer/order-status': (context) => const OrderStatusScreen(),
          '/customer/receipt': (context) => const ReceiptScreen(),
          '/kitchen/base': (context) => const KitchenBaseScreen(),
          '/kitchen/dashboard': (context) => const KitchenDashboardScreen(),
          '/kitchen/orders': (context) => const KitchenOrdersScreen(),
          '/kitchen/order-detail': (context) {
            final order = ModalRoute.of(context)!.settings.arguments as Order;
            return KitchenOrderDetailScreen(order: order);
          },
          '/rider/base': (context) => const RiderBaseScreen(),
          '/rider/dashboard': (context) => const RiderDashboardScreen(),
          '/rider/active-delivery': (context) {
            final order = ModalRoute.of(context)!.settings.arguments as Order;
            return RiderActiveDeliveryScreen(order: order);
          },
          '/rider/earnings': (context) => const RiderEarningsScreen(),
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/loading_indicator.dart';
import '../../constants/app_colors.dart';

import '../../providers/auth_provider.dart';
import '../../models/user.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    // Initialize fade animation for logo and text
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();

    // Check authentication state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAuthState();
    });
  }

  Future<void> _checkAuthState() async {
    final authProvider = context.read<AuthProvider>();
    await authProvider.loadStoredUser();
    if (authProvider.isAuthenticated) {
      switch (authProvider.user!.role) {
        case UserRole.customer:
          Navigator.pushReplacementNamed(context, '/customer/base');
          break;
        case UserRole.kitchen:
          Navigator.pushReplacementNamed(context, '/kitchen/base');
          break;
        case UserRole.rider:
          Navigator.pushReplacementNamed(context, '/rider/base');
          break;
      }
    } else {
      Navigator.pushReplacementNamed(context, '/register');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tomatoRed,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.fastfood_outlined,
                  size: 120,
                  weight: 120,
                  color: Colors.red,
                  semanticLabel: 'SwiftDine Logo',
                ),
                const SizedBox(height: 16),
                Text(
                  'SwiftDine',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontFamily: 'Lora',
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 24),
                const LoadingIndicator(
                  size: 40.0,
                  color: AppColors.saffronGold,
                  message: 'Getting things ready...',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

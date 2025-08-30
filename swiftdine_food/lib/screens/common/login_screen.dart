import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/auth_provider.dart';
import 'package:swiftdine_food/widgets/custom_button.dart';
import 'package:swiftdine_food/widgets/custom_text_field.dart';
import 'package:swiftdine_food/models/user.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      final authProvider = context.read<AuthProvider>();
      final success = await authProvider.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      if (success) {
        switch (authProvider.user!.role) {
          case UserRole.customer:
            Navigator.pushReplacementNamed(context, '/customer/base');
            break;
          case UserRole.kitchen:
            Navigator.pushReplacementNamed(context, '/kitchen/dashboard');
            break;
          case UserRole.rider:
            Navigator.pushReplacementNamed(context, '/rider/dashboard');
            break;
        }
      } else {
        setState(() {
          _errorMessage = 'Invalid email or password';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return GestureDetector(
      onTap: () {
        // dismiss keyboard on tap outside
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset:
            true, // ✅ Prevent overflow when keyboard shows
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Welcome to SwiftDine',
                    style: TextStyle(
                      fontFamily: 'Lora',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.warmBrown,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Log in to continue',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.neutralGray,
                    ),
                  ),
                  const SizedBox(height: 60),

                  /// Input Fields
                  CustomTextField(
                    controller: _emailController,
                    label: 'Email',
                    icon: Icons.email,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _passwordController,
                    label: 'Password',
                    icon: Icons.lock,
                    isPassword: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),

                  /// Error Message
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 20),
                    Text(
                      _errorMessage!,
                      style: const TextStyle(color: AppColors.canceled),
                    ),
                  ],

                  const SizedBox(height: 40), // spacing before button
                  /// Login Button (Centered visually in layout)
                  authProvider.isLoading
                      ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.tomatoRed,
                        ),
                      )
                      : CustomButton(text: 'Log In', onPressed: _login),
                  const SizedBox(height: 20),

                  /// Navigate to RegisterScreen
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: const Text(
                        'Don’t have an account? Sign Up',
                        style: TextStyle(color: AppColors.tomatoRed),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

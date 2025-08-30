import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../components/loading_indicator.dart';
import '../../constants/app_colors.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  UserRole? _selectedRole;
  bool _isLoading = false;

  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _vehicleTypeController = TextEditingController();
  final _businessNameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _errorMessage;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _vehicleTypeController.dispose();
    _businessNameController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      final authProvider = context.read<AuthProvider>();
      final success = await authProvider.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        password: _passwordController.text.trim(),
        role: _selectedRole!,
        vehicleType:
            _selectedRole == UserRole.rider
                ? _vehicleTypeController.text.trim()
                : null,
        businessName:
            _selectedRole == UserRole.kitchen
                ? _businessNameController.text.trim()
                : null,
      );
      setState(() => _isLoading = false);
      if (success) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      } else {
        setState(
          () =>
              _errorMessage =
                  'Registration failed. Email may already be in use.',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(), // ✅ Dismiss keyboard
      child: Scaffold(
        resizeToAvoidBottomInset: true, // ✅ Prevent overflow
        backgroundColor: AppColors.softCream,
        appBar: AppBar(
          title: Text(
            'SwiftDine',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Lora',
              color: AppColors.warmBrown,
            ),
          ),
          backgroundColor: AppColors.softCream,
          elevation: 0,
        ),
        body: SafeArea(
          child: Column(
            children: [
              // Progress indicator
              LinearProgressIndicator(
                value: (_currentPage + 1) / 4,
                backgroundColor: AppColors.neutralGray.withOpacity(0.3),
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.tomatoRed),
                minHeight: 4,
              ),
              Expanded(
                child:
                    _isLoading
                        ? const LoadingIndicator(
                          message: 'Creating your account...',
                          color: AppColors.tomatoRed,
                        )
                        : PageView(
                          controller: _pageController,
                          physics: const NeverScrollableScrollPhysics(),
                          onPageChanged:
                              (index) => setState(() => _currentPage = index),
                          children: [
                            _buildBasicDetailsPage(context),
                            _buildRoleSelectionPage(context),
                            _buildAdditionalInfoPage(context),
                            _buildConfirmationPage(context),
                          ],
                        ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ------------------- Pages -------------------

  Widget _buildBasicDetailsPage(BuildContext context) {
    return SingleChildScrollView(
      // ✅ Scrollable form
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Account',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontFamily: 'Lora',
                color: AppColors.warmBrown,
                fontSize: 28,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Let\'s get started!',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.neutralGray),
            ),
            const SizedBox(height: 24),
            CustomTextField(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person,
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your name'
                          : null,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              label: 'Email',
              icon: Icons.email,
              validator: (value) {
                if (value == null || value.isEmpty)
                  return 'Please enter your email';
                if (!value.contains('@')) return 'Please enter a valid email';
                return null;
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _phoneController,
              label: 'Phone Number',
              icon: Icons.phone,
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your phone number'
                          : null,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _passwordController,
              label: 'Password',
              icon: Icons.lock,
              isPassword: true,
              validator: (value) {
                if (value == null || value.isEmpty)
                  return 'Please enter a password';
                if (value.length < 6)
                  return 'Password must be at least 6 characters';
                return null;
              },
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: const TextStyle(color: AppColors.canceled),
              ),
            ],
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  CustomButton(
                    text: 'Continue',
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed:
                        () => Navigator.pushReplacementNamed(context, '/login'),
                    child: const Text(
                      'Already have an account? Log In',
                      style: TextStyle(color: AppColors.tomatoRed),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleSelectionPage(BuildContext context) {
    final roles = [
      {
        'role': UserRole.customer,
        'icon': Icons.restaurant_menu,
        'tagline': 'Order food with ease',
        'color': AppColors.tomatoRed,
      },
      {
        'role': UserRole.rider,
        'icon': Icons.directions_bike,
        'tagline': 'Deliver and earn',
        'color': AppColors.basilGreen,
      },
      {
        'role': UserRole.kitchen,
        'icon': Icons.kitchen,
        'tagline': 'Cook and share',
        'color': AppColors.saffronGold,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Choose Your Role',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Lora',
              color: AppColors.warmBrown,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'How do you want to use SwiftDine?',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.neutralGray),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.8),
              itemCount: roles.length,
              onPageChanged:
                  (index) => setState(
                    () => _selectedRole = roles[index]['role'] as UserRole,
                  ),
              itemBuilder: (context, index) {
                final isSelected = _selectedRole == roles[index]['role'];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 16,
                  ),
                  transform: Matrix4.identity()..scale(isSelected ? 1.05 : 1.0),
                  child: Card(
                    elevation: isSelected ? 8 : 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: InkWell(
                      onTap:
                          () => setState(
                            () =>
                                _selectedRole =
                                    roles[index]['role'] as UserRole,
                          ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            roles[index]['icon'] as IconData,
                            size: 64,
                            color: roles[index]['color'] as Color,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            roles[index]['role']
                                .toString()
                                .split('.')
                                .last
                                .capitalize(),
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(
                              fontFamily: 'Lora',
                              color: AppColors.warmBrown,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            roles[index]['tagline'] as String,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.neutralGray),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: CustomButton(
              text: 'Continue',
              onPressed:
                  _selectedRole != null
                      ? () => _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      )
                      : null,
              color:
                  _selectedRole != null
                      ? AppColors.tomatoRed
                      : AppColors.neutralGray,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildAdditionalInfoPage(BuildContext context) {
    return SingleChildScrollView(
      // ✅ Scrollable
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Additional Information',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Lora',
              color: AppColors.warmBrown,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tell us a bit more about you',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.neutralGray),
          ),
          const SizedBox(height: 24),
          if (_selectedRole == UserRole.rider) ...[
            CustomTextField(
              controller: _vehicleTypeController,
              label: 'Vehicle Type (e.g., Bike, Car)',
              icon: Icons.directions_car,
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your vehicle type'
                          : null,
            ),
            const SizedBox(height: 24),
          ],
          if (_selectedRole == UserRole.kitchen) ...[
            CustomTextField(
              controller: _businessNameController,
              label: 'Business Name',
              icon: Icons.store,
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your business name'
                          : null,
            ),
            const SizedBox(height: 24),
          ],
          if (_selectedRole == UserRole.customer)
            Text(
              'No additional information required.',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.neutralGray),
            ),
          const SizedBox(height: 32),
          Center(child: CustomButton(text: 'Finish', onPressed: _register)),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildConfirmationPage(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, size: 80, color: AppColors.basilGreen),
          const SizedBox(height: 24),
          Text(
            'Welcome to SwiftDine!',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontFamily: 'Lora',
              color: AppColors.warmBrown,
              fontSize: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You\'re all set as a ${_selectedRole.toString().split('.').last.capitalize()}.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.neutralGray),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Center(
            child: CustomButton(
              text: 'Get Started',
              onPressed: () {
                final authProvider = context.read<AuthProvider>();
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
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Extension to capitalize strings
extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

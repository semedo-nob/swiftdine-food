import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../models/user.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile', style: Theme.of(context).textTheme.titleLarge),
        backgroundColor: AppColors.softCream,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child:
              user == null
                  ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.tomatoRed,
                    ),
                  )
                  : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with Avatar and Role Badge
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: AppColors.tomatoRed,
                            child: Text(
                              user.name.isNotEmpty
                                  ? user.name[0].toUpperCase()
                                  : 'U',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: Colors.white, fontSize: 32),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.name,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(fontSize: 24),
                              ),
                              const SizedBox(height: 4),
                              _buildRoleBadge(context, authProvider),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Contact Information Card
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Contact Information',
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(fontSize: 18),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                '📧 Email: ${user.email}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              if (user.phone != null)
                                Text(
                                  '📞 Phone: ${user.phone}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              if (user.role == UserRole.rider &&
                                  user.vehicleType != null)
                                Text(
                                  '🚗 Vehicle: ${user.vehicleType}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              if (user.role == UserRole.kitchen &&
                                  user.businessName != null)
                                Text(
                                  '🏪 Business: ${user.businessName}',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Settings Card
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Settings',
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(fontSize: 18),
                              ),
                              const SizedBox(height: 12),
                              if (user.role == UserRole.rider)
                                ListTile(
                                  leading: Icon(
                                    Icons.power_settings_new,
                                    color:
                                        user.isOnline ?? false
                                            ? AppColors.basilGreen
                                            : AppColors.neutralGray,
                                  ),
                                  title: Text(
                                    'Online Status: ${user.isOnline ?? false ? 'Online' : 'Offline'}',
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                  onTap: () async {
                                    await authProvider.toggleOnlineStatus();
                                  },
                                ),
                              ListTile(
                                leading: const Icon(
                                  Icons.star,
                                  color: AppColors.saffronGold,
                                ),
                                title: Text(
                                  'Rate App',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Rate app functionality coming soon!',
                                      ),
                                    ),
                                  );
                                },
                              ),
                              ListTile(
                                leading: const Icon(
                                  Icons.logout,
                                  color: AppColors.canceled,
                                ),
                                title: Text(
                                  'Logout',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                onTap: () async {
                                  await authProvider.logout();
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/login',
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
        ),
      ),
    );
  }

  Widget _buildRoleBadge(BuildContext context, AuthProvider authProvider) {
    final user = authProvider.user!;
    return GestureDetector(
      onTap: () => _showRoleSwitchDialog(context, authProvider),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _getRoleColor(user.role),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Text(
              'Role: ${user.role.toString().split('.').last.capitalize()}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_drop_down, color: Colors.white),
          ],
        ),
      ),
    );
  }

  void _showRoleSwitchDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Switch Role',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Customer'),
                onTap: () async {
                  await authProvider.switchRole(UserRole.customer);
                  Navigator.pop(context);
                  _navigateToRoleScreen(context, UserRole.customer);
                },
              ),
              ListTile(
                title: const Text('Rider'),
                onTap: () async {
                  await authProvider.switchRole(UserRole.rider);
                  Navigator.pop(context);
                  _navigateToRoleScreen(context, UserRole.rider);
                },
              ),
              ListTile(
                title: const Text('Kitchen'),
                onTap: () async {
                  await authProvider.switchRole(UserRole.kitchen);
                  Navigator.pop(context);
                  _navigateToRoleScreen(context, UserRole.kitchen);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.canceled),
              ),
            ),
          ],
        );
      },
    );
  }

  void _navigateToRoleScreen(BuildContext context, UserRole role) {
    switch (role) {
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
  }

  Color _getRoleColor(UserRole role) {
    switch (role) {
      case UserRole.customer:
        return AppColors.tomatoRed;
      case UserRole.rider:
        return AppColors.basilGreen;
      case UserRole.kitchen:
        return AppColors.saffronGold;
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}

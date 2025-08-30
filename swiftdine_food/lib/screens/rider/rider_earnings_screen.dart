import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/auth_provider.dart';

class RiderEarningsScreen extends StatelessWidget {
  const RiderEarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    // Mock earnings data
    final earningsData = {
      'today': {'deliveries': 8, 'earnings': 2400.0},
      'week': {'deliveries': 45, 'earnings': 13500.0},
      'month': {'deliveries': 180, 'earnings': 54000.0},
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Earnings')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Earnings',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Hello, ${authProvider.user?.name.split(' ')[0]}!',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              _buildEarningsCard(context, 'Today', earningsData['today']!),
              const SizedBox(height: 16),
              _buildEarningsCard(context, 'This Week', earningsData['week']!),
              const SizedBox(height: 16),
              _buildEarningsCard(context, 'This Month', earningsData['month']!),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEarningsCard(
    BuildContext context,
    String period,
    Map<String, dynamic> data,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              period,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Deliveries',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      '${data['deliveries']}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.tomatoRed,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Earnings',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      'KES ${data['earnings'].toStringAsFixed(0)}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.tomatoRed,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/components/order_status_badge.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/auth_provider.dart';
import 'package:swiftdine_food/providers/order_provider.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:collection/collection.dart';

class RiderDashboardScreen extends StatefulWidget {
  const RiderDashboardScreen({super.key});

  @override
  _RiderDashboardScreenState createState() => _RiderDashboardScreenState();
}

class _RiderDashboardScreenState extends State<RiderDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final orderProvider = context.watch<OrderProvider>();

    final activeDelivery =
        orderProvider.orders.firstWhereOrNull(
          (o) =>
              o.status == OrderStatus.outForDelivery &&
              o.assignedRiderId == authProvider.user?.id,
        ) ??
        orderProvider.orders.firstWhereOrNull(
          (o) =>
              o.status == OrderStatus.ready &&
              o.assignedRiderId == authProvider.user?.id,
        );

    final availableOrders =
        orderProvider.orders
            .where(
              (o) => o.status == OrderStatus.ready && o.assignedRiderId == null,
            )
            .toList();

    final todayStats = {
      'deliveries': 8,
      'earnings': 2400.0,
      'onlineTime': '6h 30m',
    };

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
                          'Rider Dashboard',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          'Welcome back, ${authProvider.user?.name.split(' ')[0]}!',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          authProvider.user?.isOnline ?? false
                              ? 'Online'
                              : 'Offline',
                          style: TextStyle(
                            color:
                                authProvider.user?.isOnline ?? false
                                    ? AppColors.ready
                                    : AppColors.neutralGray,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Switch(
                          value: authProvider.user?.isOnline ?? false,
                          onChanged: (_) => authProvider.toggleOnlineStatus(),
                          activeTrackColor: AppColors.ready,
                          inactiveTrackColor: AppColors.neutralGray,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Today's Stats
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's Performance",
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildStatCard(
                          context,
                          'Deliveries',
                          todayStats['deliveries'].toString(),
                          Icons.delivery_dining,
                          AppColors.tomatoRed,
                        ),
                        const SizedBox(width: 8),
                        _buildStatCard(
                          context,
                          'Earnings',
                          'KES ${todayStats['earnings']}',
                          Icons.attach_money,
                          AppColors.basilGreen,
                        ),
                        const SizedBox(width: 8),
                        _buildStatCard(
                          context,
                          'Online Time',
                          todayStats['onlineTime'] as String,
                          Icons.access_time,
                          AppColors.saffronGold,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Active Delivery
              if (activeDelivery != null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Active Delivery',
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      Card(
                        color: AppColors.peach,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(
                            color: AppColors.tomatoRed,
                            width: 2,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '#${activeDelivery.id.substring(activeDelivery.id.length - 6)}',
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  OrderStatusBadge(
                                    status: activeDelivery.status,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                activeDelivery.customerName,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              Text(
                                activeDelivery.deliveryAddress ?? 'No address',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_pin,
                                        size: 16,
                                        color: AppColors.neutralGray,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _getDistance(activeDelivery),
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.access_time,
                                        size: 16,
                                        color: AppColors.neutralGray,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _getETA(activeDelivery),
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.attach_money,
                                        size: 16,
                                        color: AppColors.neutralGray,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'KES ${activeDelivery.total.toStringAsFixed(0)}',
                                        style:
                                            Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.phone, size: 16),
                                    label: const Text('Call Customer'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.basilGreen,
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed:
                                        () => orderProvider.markDelivered(
                                          activeDelivery.id,
                                        ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.tomatoRed,
                                    ),
                                    child: const Text('Mark Delivered'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              // Available Deliveries
              if ((authProvider.user?.isOnline ?? false) &&
                  activeDelivery == null)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Available Deliveries (${availableOrders.length})',
                        style: Theme.of(
                          context,
                        ).textTheme.titleLarge?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      availableOrders.isEmpty
                          ? Center(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.delivery_dining,
                                  size: 48,
                                  color: AppColors.neutralGray,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No deliveries available',
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(fontSize: 16),
                                ),
                                Text(
                                  'New delivery requests will appear here',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          )
                          : Column(
                            children:
                                availableOrders.map((order) {
                                  return Card(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '#${order.id.substring(order.id.length - 6)}',
                                                style: Theme.of(
                                                  context,
                                                ).textTheme.bodyLarge?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              OrderStatusBadge(
                                                status: order.status,
                                                size: 'small',
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            order.customerName,
                                            style:
                                                Theme.of(
                                                  context,
                                                ).textTheme.bodyLarge,
                                          ),
                                          Text(
                                            order.deliveryAddress ??
                                                'No address',
                                            style:
                                                Theme.of(
                                                  context,
                                                ).textTheme.bodyMedium,
                                          ),
                                          const SizedBox(height: 12),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.location_pin,
                                                    size: 14,
                                                    color:
                                                        AppColors.neutralGray,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    _getDistance(order),
                                                    style:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.access_time,
                                                    size: 14,
                                                    color:
                                                        AppColors.neutralGray,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    _getETA(order),
                                                    style:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.attach_money,
                                                    size: 14,
                                                    color:
                                                        AppColors.neutralGray,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    'KES ${order.total.toStringAsFixed(0)}',
                                                    style:
                                                        Theme.of(
                                                          context,
                                                        ).textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 16),
                                          ElevatedButton(
                                            onPressed: () {
                                              orderProvider.assignRider(
                                                order.id,
                                                authProvider.user!.id,
                                              );
                                              Navigator.pushNamed(
                                                context,
                                                '/rider/active-delivery',
                                                arguments: order,
                                              );
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  AppColors.tomatoRed,
                                            ),
                                            child: const Text(
                                              'Accept Delivery',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                          ),
                    ],
                  ),
                ),
              // Offline Message
              if (!(authProvider.user?.isOnline ?? false))
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "You're currently offline",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkBrown,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Turn on availability to start receiving delivery requests',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.neutralGray,
                        ),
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

  String _getDistance(Order order) {
    return '${(1 + (5 * (DateTime.now().millisecondsSinceEpoch % 1000) / 1000)).toStringAsFixed(1)} km';
  }

  String _getETA(Order order) {
    return '${10 + (20 * (DateTime.now().millisecondsSinceEpoch % 1000) / 1000).toInt()} min';
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color iconColor,
  ) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 24, color: iconColor),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 4),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

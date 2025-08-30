import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/components/order_status_badge.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/providers/order_provider.dart';
import 'package:swiftdine_food/models/order.dart';

class KitchenDashboardScreen extends StatefulWidget {
  const KitchenDashboardScreen({super.key});

  @override
  _KitchenDashboardScreenState createState() => _KitchenDashboardScreenState();
}

class _KitchenDashboardScreenState extends State<KitchenDashboardScreen> {
  OrderStatus? _selectedStatus;

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();

    final statusFilters = [
      {
        'status': null,
        'label': 'All Orders',
        'count': orderProvider.orders.length,
      },
      {
        'status': OrderStatus.pending,
        'label': 'Pending',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.pending)
                .length,
      },
      {
        'status': OrderStatus.cooking,
        'label': 'Cooking',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.cooking)
                .length,
      },
      {
        'status': OrderStatus.ready,
        'label': 'Ready',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.ready)
                .length,
      },
    ];

    final filteredOrders =
        _selectedStatus == null
            ? orderProvider.orders
            : orderProvider.orders
                .where((o) => o.status == _selectedStatus)
                .toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kitchen Dashboard',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Manage incoming orders',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.filter_list,
                      color: AppColors.neutralGray,
                    ),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            // Status Filters
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children:
                    statusFilters.map((filter) {
                      final isSelected = _selectedStatus == filter['status'];
                      return Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: FilterChip(
                          label: Text(
                            '${filter['label']} (${filter['count']})',
                            style: TextStyle(
                              color:
                                  isSelected
                                      ? Colors.white
                                      : AppColors.neutralGray,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: AppColors.tomatoRed,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: const BorderSide(color: AppColors.softCream),
                          ),
                          onSelected:
                              (_) => setState(
                                () =>
                                    _selectedStatus =
                                        filter['status'] as OrderStatus?,
                              ),
                        ),
                      );
                    }).toList(),
              ),
            ),
            // Orders List
            Expanded(
              child:
                  filteredOrders.isEmpty
                      ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 48,
                              color: AppColors.neutralGray,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No orders found',
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(fontSize: 18),
                            ),
                            Text(
                              'New orders will appear here',
                              style: Theme.of(context).textTheme.bodyMedium,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      )
                      : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        itemCount: filteredOrders.length,
                        itemBuilder: (context, index) {
                          final order = filteredOrders[index];
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '#${order.id.substring(order.id.length - 6)}',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge?.copyWith(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            order.customerName,
                                            style:
                                                Theme.of(
                                                  context,
                                                ).textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          OrderStatusBadge(
                                            status: order.status,
                                          ),
                                          Text(
                                            _getTimeSince(order.createdAt),
                                            style:
                                                Theme.of(
                                                  context,
                                                ).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  ...order.items.map(
                                    (item) => Text(
                                      '${item.quantity}x ${item.menuItem.name}',
                                      style:
                                          Theme.of(
                                            context,
                                          ).textTheme.bodyMedium,
                                    ),
                                  ),
                                  if (order.notes != null) ...[
                                    const SizedBox(height: 12),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: AppColors.peach,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Special Instructions:',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.tomatoRed,
                                            ),
                                          ),
                                          Text(
                                            order.notes!,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium?.copyWith(
                                              fontStyle: FontStyle.italic,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'KES ${order.total.toStringAsFixed(0)}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyLarge?.copyWith(
                                          color: AppColors.tomatoRed,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (order.status == OrderStatus.pending)
                                        ElevatedButton.icon(
                                          onPressed:
                                              () => orderProvider.startCooking(
                                                order.id,
                                              ),
                                          icon: const Icon(
                                            Icons.kitchen,
                                            size: 16,
                                          ),
                                          label: const Text('Start Cooking'),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.cooking,
                                          ),
                                        ),
                                      if (order.status == OrderStatus.cooking)
                                        ElevatedButton.icon(
                                          onPressed:
                                              () => orderProvider.markReady(
                                                order.id,
                                              ),
                                          icon: const Icon(
                                            Icons.check_circle,
                                            size: 16,
                                          ),
                                          label: const Text('Mark Ready'),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.ready,
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTimeSince(DateTime date) {
    final minutes = DateTime.now().difference(date).inMinutes;
    return '${minutes}m ago';
  }
}

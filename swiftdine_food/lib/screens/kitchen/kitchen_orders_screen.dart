import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:swiftdine_food/components/order_status_badge.dart';
import 'package:swiftdine_food/constants/app_colors.dart';
import 'package:swiftdine_food/models/order.dart';
import 'package:swiftdine_food/providers/order_provider.dart';

class KitchenOrdersScreen extends StatefulWidget {
  const KitchenOrdersScreen({super.key});

  @override
  _KitchenOrdersScreenState createState() => _KitchenOrdersScreenState();
}

class _KitchenOrdersScreenState extends State<KitchenOrdersScreen> {
  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final orderProvider = context.watch<OrderProvider>();
    final filters = [
      {'label': 'All', 'count': orderProvider.orders.length},
      {
        'label': 'Pending',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.pending)
                .length,
      },
      {
        'label': 'Cooking',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.cooking)
                .length,
      },
      {
        'label': 'Ready',
        'count':
            orderProvider.orders
                .where((o) => o.status == OrderStatus.ready)
                .length,
      },
    ];

    final filteredOrders =
        _selectedFilter == 'All'
            ? orderProvider.orders
            : orderProvider.orders
                .where(
                  (o) =>
                      o.status.toString().split('.').last ==
                      _selectedFilter.toLowerCase(),
                )
                .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('All Orders')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children:
                      filters.map((filter) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: Text(
                              '${filter['label']} (${filter['count']})',
                              style: TextStyle(
                                color:
                                    _selectedFilter == filter['label']
                                        ? Colors.white
                                        : AppColors.neutralGray,
                              ),
                            ),
                            selected: _selectedFilter == filter['label'],
                            selectedColor: AppColors.tomatoRed,
                            backgroundColor: Colors.white,
                            onSelected:
                                (_) => setState(
                                  () =>
                                      _selectedFilter =
                                          filter['label'] as String,
                                ),
                          ),
                        );
                      }).toList(),
                ),
              ),
            ),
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
                            child: ListTile(
                              title: Text(
                                '#${order.id.substring(order.id.length - 6)}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(order.customerName),
                                  const SizedBox(height: 4),
                                  OrderStatusBadge(
                                    status: order.status,
                                    size: 'small',
                                  ),
                                ],
                              ),
                              trailing: Text(
                                'KES ${order.total.toStringAsFixed(0)}',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: AppColors.tomatoRed),
                              ),
                              onTap:
                                  () => Navigator.pushNamed(
                                    context,
                                    '/kitchen/order-detail',
                                    arguments: order,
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
}

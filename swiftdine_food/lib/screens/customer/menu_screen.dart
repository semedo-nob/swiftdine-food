import 'package:flutter/material.dart';
import '../../components/menu_card.dart';
import '../../constants/app_colors.dart';
import '../../data/menu_data.dart';
import '../../models/menu_item.dart';
import '../../providers/cart_provider.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  _MenuScreenState createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _selectedCategory = 'all';

  List<MenuItem> get filteredItems {
    if (_selectedCategory == 'all') return allMenuItems;
    return allMenuItems
        .where((item) => item.category == _selectedCategory)
        .toList();
  }

  List<String> get categories => [
    'all',
    ...allMenuItems.map((item) => item.category).toSet().toList(),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Menu')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Filter
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children:
                    categories.map((category) {
                      final isSelected = _selectedCategory == category;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(
                            category.capitalize(),
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(
                              color:
                                  isSelected
                                      ? Colors.white
                                      : AppColors.neutralGray,
                              fontWeight:
                                  isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: AppColors.tomatoRed,
                          backgroundColor: AppColors.softCream,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color:
                                  isSelected
                                      ? AppColors.tomatoRed
                                      : AppColors.neutralGray.withOpacity(0.2),
                            ),
                          ),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => _selectedCategory = category);
                            }
                          },
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
          // Menu Items
          Expanded(
            child:
                filteredItems.isEmpty
                    ? Center(
                      child: Text(
                        'No items in this category',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    )
                    : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: filteredItems.length,
                      itemBuilder: (context, index) {
                        final item = filteredItems[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: MenuCard(
                            item: item,
                            onAddToCart: (item) => cartProvider.addItem(item),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}

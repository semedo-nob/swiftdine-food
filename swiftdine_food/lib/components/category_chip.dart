import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/category.dart';

class CategoryChip extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onPress;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Row(
        children: [
          Text(category.icon, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
          Text(
            category.name,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.neutralGray,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      selected: isSelected,
      selectedColor: AppColors.tomatoRed,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.softCream),
      ),
      onSelected: (_) => onPress(),
    );
  }
}

import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../models/menu_item.dart';

class MenuCard extends StatelessWidget {
  final MenuItem item;
  final Function(MenuItem) onAddToCart;

  const MenuCard({super.key, required this.item, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              item.imageUrl,
              width: 150,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder:
                  (context, error, stackTrace) => Container(
                    width: 150,
                    height: 100,
                    color: AppColors.neutralGray,
                    child: const Icon(Icons.broken_image, color: Colors.white),
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                Text(
                  item.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: AppColors.saffronGold,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${item.rating} (${item.reviews} reviews)',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.neutralGray,
                      ),
                    ),
                  ],
                ),
                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.tomatoRed,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (item.allergens.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Allergens: ${item.allergens.join(', ')}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.canceled,
                      fontSize: 12,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: const Icon(
                      Icons.add_circle,
                      color: AppColors.tomatoRed,
                    ),
                    onPressed: () => onAddToCart(item),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

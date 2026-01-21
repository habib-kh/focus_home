import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../models/home/furniture_item.dart';
import '../../providers/shop/shop_provider.dart';
import '../../providers/user/user_provider.dart';
import '../../widgets/common/coin_display.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shopItems = ref.watch(shopItemsProvider);
    final userCoins = ref.watch(userCoinsProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        actions: [
          CoinDisplay(coins: userCoins),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // Category filter
          _CategoryFilter(
            selectedCategory: selectedCategory,
            onCategorySelected: (category) {
              ref.read(selectedCategoryProvider.notifier).state = category;
            },
          ),

          // Shop items grid
          Expanded(
            child: shopItems.isEmpty
                ? Center(
                    child: Text(
                      'No items in this category',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: shopItems.length,
                    itemBuilder: (context, index) {
                      final item = shopItems[index];
                      return _ShopItemCard(item: item);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _CategoryFilter extends StatelessWidget {
  final FurnitureCategory? selectedCategory;
  final ValueChanged<FurnitureCategory?> onCategorySelected;

  const _CategoryFilter({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final categories = [
      (null, 'All', Icons.apps),
      (FurnitureCategory.chair, 'Chairs', Icons.chair),
      (FurnitureCategory.sofa, 'Sofas', Icons.weekend),
      (FurnitureCategory.table, 'Tables', Icons.table_restaurant),
      (FurnitureCategory.plant, 'Plants', Icons.local_florist),
      (FurnitureCategory.decoration, 'Decor', Icons.image),
    ];

    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final (category, label, icon) = categories[index];
          final isSelected = selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: FilterChip(
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 16),
                  const SizedBox(width: 4),
                  Text(label),
                ],
              ),
              selected: isSelected,
              onSelected: (_) => onCategorySelected(category),
              selectedColor: AppColors.primaryLight.withOpacity(0.3),
              checkmarkColor: AppColors.primary,
            ),
          );
        },
      ),
    );
  }
}

class _ShopItemCard extends ConsumerWidget {
  final FurnitureItem item;

  const _ShopItemCard({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOwned = ref.watch(ownsFurnitureProvider(item.id));
    final canAfford = ref.watch(canAffordProvider(item.price));

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showItemDetails(context, ref, isOwned, canAfford),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Item preview
            Expanded(
              flex: 3,
              child: Container(
                color: AppColors.surfaceVariant,
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        item.emoji ?? '📦',
                        style: const TextStyle(fontSize: 48),
                      ),
                    ),
                    if (isOwned)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'OWNED',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Item info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: Theme.of(context).textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    if (!isOwned)
                      Row(
                        children: [
                          Icon(
                            Icons.monetization_on,
                            size: 16,
                            color: canAfford
                                ? AppColors.coin
                                : AppColors.textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${item.price}',
                            style:
                                Theme.of(context).textTheme.labelLarge?.copyWith(
                                      color: canAfford
                                          ? AppColors.coin
                                          : AppColors.textSecondary,
                                      fontWeight: FontWeight.bold,
                                    ),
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
    );
  }

  void _showItemDetails(
      BuildContext context, WidgetRef ref, bool isOwned, bool canAfford) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.emoji ?? '📦',
              style: const TextStyle(fontSize: 64),
            ),
            const SizedBox(height: 16),
            Text(
              item.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              item.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Size: ${item.widthCells}x${item.heightCells}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            if (isOwned)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, color: AppColors.success),
                    const SizedBox(width: 8),
                    Text(
                      'Already owned',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.success,
                          ),
                    ),
                  ],
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: canAfford
                      ? () {
                          ref.read(userProvider.notifier).spendCoins(item.price);
                          ref
                              .read(userProvider.notifier)
                              .addFurniture(item.id);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Purchased ${item.name}!'),
                              backgroundColor: AppColors.success,
                            ),
                          );
                        }
                      : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.shopping_cart, size: 20),
                      const SizedBox(width: 8),
                      Text('Buy for ${item.price}'),
                      const SizedBox(width: 4),
                      const Icon(Icons.monetization_on, size: 16),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

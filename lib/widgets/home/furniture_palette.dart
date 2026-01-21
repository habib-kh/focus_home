import 'package:flutter/material.dart';
import '../../models/home/furniture_item.dart';
import '../../core/theme/app_colors.dart';

class FurniturePalette extends StatelessWidget {
  final List<FurnitureItem> furniture;
  final String? selectedId;
  final Function(FurnitureItem) onSelect;

  const FurniturePalette({
    super.key,
    required this.furniture,
    this.selectedId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    if (furniture.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            'No furniture owned yet.\nVisit the shop to buy some!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
      );
    }

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              'My Furniture',
              style: Theme.of(context).textTheme.titleSmall,
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: furniture.length,
              itemBuilder: (context, index) {
                final item = furniture[index];
                final isSelected = selectedId == item.id;

                return GestureDetector(
                  onTap: () => onSelect(item),
                  child: Container(
                    width: 64,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withOpacity(0.2)
                          : AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color:
                            isSelected ? AppColors.primary : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.emoji ?? '📦',
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.name,
                          style: Theme.of(context).textTheme.labelSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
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
    );
  }
}

class SelectedItemActions extends StatelessWidget {
  final VoidCallback onRotate;
  final VoidCallback onRemove;
  final VoidCallback onDeselect;

  const SelectedItemActions({
    super.key,
    required this.onRotate,
    required this.onRemove,
    required this.onDeselect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onRotate,
            icon: const Icon(Icons.rotate_right),
            tooltip: 'Rotate',
          ),
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.delete, color: AppColors.error),
            tooltip: 'Remove',
          ),
          IconButton(
            onPressed: onDeselect,
            icon: const Icon(Icons.close),
            tooltip: 'Deselect',
          ),
        ],
      ),
    );
  }
}

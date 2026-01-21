import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/home/isometric_room.dart';
import '../../providers/user/user_provider.dart';
import '../../widgets/common/coin_display.dart';

// Provider for placed furniture in the room
final placedFurnitureProvider = StateNotifierProvider<PlacedFurnitureNotifier, List<PlacedFurniture3D>>((ref) {
  return PlacedFurnitureNotifier();
});

class PlacedFurnitureNotifier extends StateNotifier<List<PlacedFurniture3D>> {
  PlacedFurnitureNotifier() : super([
    // Start with some default furniture for testing
    const PlacedFurniture3D(id: '1', furnitureId: 'sofa', type: FurnitureType3D.sofa, x: 0.5, y: 0.65),
    const PlacedFurniture3D(id: '2', furnitureId: 'coffee_table', type: FurnitureType3D.coffeeTable, x: 0.5, y: 0.78),
    const PlacedFurniture3D(id: '3', furnitureId: 'plant', type: FurnitureType3D.plant, x: 0.15, y: 0.6),
    const PlacedFurniture3D(id: '4', furnitureId: 'floor_lamp', type: FurnitureType3D.floorLamp, x: 0.85, y: 0.55),
    const PlacedFurniture3D(id: '5', furnitureId: 'rug', type: FurnitureType3D.rug, x: 0.5, y: 0.72),
  ]);

  void addFurniture(FurnitureType3D type) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    state = [
      ...state,
      PlacedFurniture3D(
        id: id,
        furnitureId: type.name,
        type: type,
        x: 0.5,
        y: 0.7,
      ),
    ];
  }

  void updatePosition(String id, double x, double y) {
    state = state.map((f) {
      if (f.id == id) {
        return f.copyWith(x: x, y: y);
      }
      return f;
    }).toList();
  }

  void removeFurniture(String id) {
    state = state.where((f) => f.id != id).toList();
  }

  void rotateFurniture(String id) {
    state = state.map((f) {
      if (f.id == id) {
        return f.copyWith(rotation: (f.rotation + 90) % 360);
      }
      return f;
    }).toList();
  }
}

// Selected furniture provider
final selectedFurnitureIdProvider = StateProvider<String?>((ref) => null);
final isEditModeProvider = StateProvider<bool>((ref) => false);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placedFurniture = ref.watch(placedFurnitureProvider);
    final selectedId = ref.watch(selectedFurnitureIdProvider);
    final isEditMode = ref.watch(isEditModeProvider);
    final userCoins = ref.watch(userCoinsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Home'),
        backgroundColor: const Color(0xFF87CEEB),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          CoinDisplay(coins: userCoins),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(isEditMode ? Icons.check : Icons.edit),
            onPressed: () {
              ref.read(isEditModeProvider.notifier).state = !isEditMode;
              ref.read(selectedFurnitureIdProvider.notifier).state = null;
            },
            tooltip: isEditMode ? 'Done' : 'Edit Room',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Room view
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                IsometricRoom(
                  furniture: placedFurniture,
                  selectedFurnitureId: selectedId,
                  onFurnitureTap: isEditMode
                      ? (id) {
                          ref.read(selectedFurnitureIdProvider.notifier).state = id;
                        }
                      : null,
                  onFurnitureDrag: isEditMode
                      ? (id, offset) {
                          ref.read(placedFurnitureProvider.notifier).updatePosition(
                                id,
                                offset.dx,
                                offset.dy,
                              );
                        }
                      : null,
                ),

                // Edit mode overlay
                if (isEditMode && selectedId != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: _EditActions(
                      onRotate: () {
                        ref.read(placedFurnitureProvider.notifier).rotateFurniture(selectedId);
                      },
                      onRemove: () {
                        ref.read(placedFurnitureProvider.notifier).removeFurniture(selectedId);
                        ref.read(selectedFurnitureIdProvider.notifier).state = null;
                      },
                    ),
                  ),

                // Edit mode indicator
                if (isEditMode)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.edit, color: Colors.white, size: 16),
                          SizedBox(width: 4),
                          Text(
                            'Edit Mode',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Furniture palette (only in edit mode)
          if (isEditMode)
            _FurniturePalette(
              onSelect: (type) {
                ref.read(placedFurnitureProvider.notifier).addFurniture(type);
              },
            ),
        ],
      ),
    );
  }
}

class _EditActions extends StatelessWidget {
  final VoidCallback onRotate;
  final VoidCallback onRemove;

  const _EditActions({
    required this.onRotate,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.rotate_right, color: AppColors.primary),
            onPressed: onRotate,
            tooltip: 'Rotate',
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: AppColors.error),
            onPressed: onRemove,
            tooltip: 'Remove',
          ),
        ],
      ),
    );
  }
}

class _FurniturePalette extends StatelessWidget {
  final Function(FurnitureType3D) onSelect;

  const _FurniturePalette({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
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
              'Add Furniture',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _FurnitureOption(
                  type: FurnitureType3D.sofa,
                  name: 'Sofa',
                  icon: '🛋️',
                  color: const Color(0xFF4A90D9),
                  onTap: () => onSelect(FurnitureType3D.sofa),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.armchair,
                  name: 'Armchair',
                  icon: '🪑',
                  color: const Color(0xFFE07B39),
                  onTap: () => onSelect(FurnitureType3D.armchair),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.coffeeTable,
                  name: 'Coffee Table',
                  icon: '🪵',
                  color: const Color(0xFFD2B48C),
                  onTap: () => onSelect(FurnitureType3D.coffeeTable),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.bed,
                  name: 'Bed',
                  icon: '🛏️',
                  color: const Color(0xFFA0522D),
                  onTap: () => onSelect(FurnitureType3D.bed),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.bookshelf,
                  name: 'Bookshelf',
                  icon: '📚',
                  color: const Color(0xFF8B4513),
                  onTap: () => onSelect(FurnitureType3D.bookshelf),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.plant,
                  name: 'Plant',
                  icon: '🪴',
                  color: const Color(0xFF228B22),
                  onTap: () => onSelect(FurnitureType3D.plant),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.floorLamp,
                  name: 'Lamp',
                  icon: '🪔',
                  color: const Color(0xFFFFD700),
                  onTap: () => onSelect(FurnitureType3D.floorLamp),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.tv,
                  name: 'TV',
                  icon: '📺',
                  color: const Color(0xFF2F2F2F),
                  onTap: () => onSelect(FurnitureType3D.tv),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.rug,
                  name: 'Rug',
                  icon: '🧶',
                  color: const Color(0xFF8B0000),
                  onTap: () => onSelect(FurnitureType3D.rug),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.desk,
                  name: 'Desk',
                  icon: '🪑',
                  color: const Color(0xFF8B7355),
                  onTap: () => onSelect(FurnitureType3D.desk),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.cabinet,
                  name: 'Cabinet',
                  icon: '🗄️',
                  color: const Color(0xFFDEB887),
                  onTap: () => onSelect(FurnitureType3D.cabinet),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.dresser,
                  name: 'Dresser',
                  icon: '🪞',
                  color: const Color(0xFFFFFFFF),
                  onTap: () => onSelect(FurnitureType3D.dresser),
                ),
                _FurnitureOption(
                  type: FurnitureType3D.wallArt,
                  name: 'Wall Art',
                  icon: '🖼️',
                  color: const Color(0xFFFFFAF0),
                  onTap: () => onSelect(FurnitureType3D.wallArt),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FurnitureOption extends StatelessWidget {
  final FurnitureType3D type;
  final String name;
  final String icon;
  final Color color;
  final VoidCallback onTap;

  const _FurnitureOption({
    required this.type,
    required this.name,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withOpacity(0.2),
              color.withOpacity(0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(icon, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(
              name,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Keep old SelectedItemActions for compatibility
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
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.rotate_right),
            onPressed: onRotate,
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: AppColors.error),
            onPressed: onRemove,
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: onDeselect,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/home/furniture_item.dart';
import '../../models/shop/shop_item.dart';
import '../user/user_provider.dart';

// Selected category filter
final selectedCategoryProvider = StateProvider<FurnitureCategory?>((ref) => null);

// Shop items filtered by category
final shopItemsProvider = Provider<List<FurnitureItem>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  final allItems = FurnitureCatalog.getAvailable();

  if (category == null) {
    return allItems;
  }

  return allItems.where((item) => item.category == category).toList();
});

// User's owned furniture
final ownedFurnitureProvider = Provider<List<FurnitureItem>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return [];

  return user.ownedFurnitureIds
      .map((id) => FurnitureCatalog.getById(id))
      .whereType<FurnitureItem>()
      .toList();
});

// Check if user owns a specific furniture
final ownsFurnitureProvider = Provider.family<bool, String>((ref, furnitureId) {
  final user = ref.watch(userProvider);
  if (user == null) return false;
  return user.ownedFurnitureIds.contains(furnitureId);
});

// Check if user can afford a furniture item
final canAffordProvider = Provider.family<bool, int>((ref, price) {
  final coins = ref.watch(userCoinsProvider);
  return coins >= price;
});

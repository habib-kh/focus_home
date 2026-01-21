import '../home/furniture_item.dart';

// Default furniture catalog for the shop
class FurnitureCatalog {
  static List<FurnitureItem> get all => [
        // Chairs
        const FurnitureItem(
          id: 'chair_1',
          name: 'Wooden Chair',
          description: 'A simple wooden chair',
          category: FurnitureCategory.chair,
          price: 30,
          widthCells: 1,
          heightCells: 1,
          emoji: '🪑',
        ),
        const FurnitureItem(
          id: 'chair_2',
          name: 'Office Chair',
          description: 'Comfortable office chair',
          category: FurnitureCategory.chair,
          price: 80,
          widthCells: 1,
          heightCells: 1,
          emoji: '💺',
        ),

        // Sofas
        const FurnitureItem(
          id: 'sofa_1',
          name: 'Cozy Sofa',
          description: 'A comfortable 2-seater sofa',
          category: FurnitureCategory.sofa,
          price: 150,
          widthCells: 2,
          heightCells: 1,
          emoji: '🛋️',
        ),

        // Tables
        const FurnitureItem(
          id: 'table_1',
          name: 'Coffee Table',
          description: 'Small wooden coffee table',
          category: FurnitureCategory.table,
          price: 50,
          widthCells: 2,
          heightCells: 1,
          emoji: '🪵',
        ),
        const FurnitureItem(
          id: 'table_2',
          name: 'Desk',
          description: 'Work desk for productivity',
          category: FurnitureCategory.table,
          price: 120,
          widthCells: 2,
          heightCells: 1,
          emoji: '🖥️',
        ),

        // Beds
        const FurnitureItem(
          id: 'bed_1',
          name: 'Single Bed',
          description: 'Cozy single bed',
          category: FurnitureCategory.bed,
          price: 200,
          widthCells: 2,
          heightCells: 3,
          emoji: '🛏️',
        ),

        // Plants
        const FurnitureItem(
          id: 'plant_1',
          name: 'Potted Plant',
          description: 'Brings life to your room',
          category: FurnitureCategory.plant,
          price: 25,
          widthCells: 1,
          heightCells: 1,
          emoji: '🪴',
        ),
        const FurnitureItem(
          id: 'plant_2',
          name: 'Cactus',
          description: 'Low maintenance desert plant',
          category: FurnitureCategory.plant,
          price: 20,
          widthCells: 1,
          heightCells: 1,
          emoji: '🌵',
        ),
        const FurnitureItem(
          id: 'plant_3',
          name: 'Flower Pot',
          description: 'Colorful flowers',
          category: FurnitureCategory.plant,
          price: 35,
          widthCells: 1,
          heightCells: 1,
          emoji: '🌸',
        ),

        // Lamps
        const FurnitureItem(
          id: 'lamp_1',
          name: 'Floor Lamp',
          description: 'Tall standing lamp',
          category: FurnitureCategory.lamp,
          price: 60,
          widthCells: 1,
          heightCells: 1,
          emoji: '🪔',
        ),

        // Decorations
        const FurnitureItem(
          id: 'deco_1',
          name: 'Picture Frame',
          description: 'Beautiful wall art',
          category: FurnitureCategory.decoration,
          price: 40,
          widthCells: 1,
          heightCells: 1,
          emoji: '🖼️',
        ),
        const FurnitureItem(
          id: 'deco_2',
          name: 'Bookshelf',
          description: 'Store your favorite books',
          category: FurnitureCategory.storage,
          price: 100,
          widthCells: 2,
          heightCells: 1,
          emoji: '📚',
        ),
        const FurnitureItem(
          id: 'deco_3',
          name: 'TV',
          description: 'Entertainment center',
          category: FurnitureCategory.decoration,
          price: 250,
          widthCells: 2,
          heightCells: 1,
          emoji: '📺',
        ),

        // Rugs
        const FurnitureItem(
          id: 'rug_1',
          name: 'Small Rug',
          description: 'Cozy floor covering',
          category: FurnitureCategory.rug,
          price: 45,
          widthCells: 2,
          heightCells: 2,
          emoji: '🟫',
        ),

        // Special items (milestone rewards)
        const FurnitureItem(
          id: 'special_1',
          name: 'Trophy',
          description: 'Awarded for 10 hours of focus',
          category: FurnitureCategory.decoration,
          price: 0,
          widthCells: 1,
          heightCells: 1,
          emoji: '🏆',
          isSpecial: true,
          unlockRequirement: '10_hours_focus',
          isAvailable: false,
        ),
        const FurnitureItem(
          id: 'special_2',
          name: 'Gold Star',
          description: 'Awarded for 7-day streak',
          category: FurnitureCategory.decoration,
          price: 0,
          widthCells: 1,
          heightCells: 1,
          emoji: '⭐',
          isSpecial: true,
          unlockRequirement: '7_day_streak',
          isAvailable: false,
        ),
      ];

  static FurnitureItem? getById(String id) {
    try {
      return all.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<FurnitureItem> getByCategory(FurnitureCategory category) {
    return all.where((item) => item.category == category).toList();
  }

  static List<FurnitureItem> getAvailable() {
    return all.where((item) => item.isAvailable && !item.isSpecial).toList();
  }

  static List<FurnitureItem> getSpecial() {
    return all.where((item) => item.isSpecial).toList();
  }
}

import '../models/home/furniture_item.dart';
import '../widgets/home/isometric_room.dart';

/// Catalog of all available furniture items with sprite asset paths
class FurnitureCatalog {
  static final List<FurnitureItem> items = [
    // Living Room
    const FurnitureItem(
      id: 'sofa_blue',
      name: 'Blue Sofa',
      description: 'A comfortable blue sofa for your living room',
      category: FurnitureCategory.sofa,
      price: 150,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/sofa_blue.png',
      emoji: '🛋️',
    ),
    const FurnitureItem(
      id: 'sofa_beige',
      name: 'Beige Sofa',
      description: 'An elegant beige sofa',
      category: FurnitureCategory.sofa,
      price: 175,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/sofa_beige.png',
      emoji: '🛋️',
    ),
    const FurnitureItem(
      id: 'armchair_orange',
      name: 'Orange Armchair',
      description: 'A cozy orange armchair',
      category: FurnitureCategory.chair,
      price: 80,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/armchair_orange.png',
      emoji: '🪑',
    ),
    const FurnitureItem(
      id: 'armchair_green',
      name: 'Green Armchair',
      description: 'A stylish green armchair',
      category: FurnitureCategory.chair,
      price: 85,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/armchair_green.png',
      emoji: '🪑',
    ),
    const FurnitureItem(
      id: 'coffee_table',
      name: 'Coffee Table',
      description: 'A wooden coffee table for your living room',
      category: FurnitureCategory.table,
      price: 60,
      widthCells: 2,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/coffee_table.png',
      emoji: '🪵',
    ),
    const FurnitureItem(
      id: 'tv_stand',
      name: 'TV Stand',
      description: 'Modern TV entertainment center',
      category: FurnitureCategory.storage,
      price: 120,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/tv_stand.png',
      emoji: '📺',
    ),
    const FurnitureItem(
      id: 'bookshelf',
      name: 'Bookshelf',
      description: 'A tall bookshelf for your book collection',
      category: FurnitureCategory.storage,
      price: 100,
      widthCells: 2,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/bookshelf.png',
      emoji: '📚',
    ),
    const FurnitureItem(
      id: 'floor_lamp',
      name: 'Floor Lamp',
      description: 'An elegant standing lamp',
      category: FurnitureCategory.lamp,
      price: 45,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/floor_lamp.png',
      emoji: '🪔',
    ),
    const FurnitureItem(
      id: 'rug_red',
      name: 'Red Rug',
      description: 'A beautiful red patterned rug',
      category: FurnitureCategory.rug,
      price: 70,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/rug_red.png',
      emoji: '🧶',
    ),
    const FurnitureItem(
      id: 'curtains',
      name: 'Curtains',
      description: 'Elegant window curtains',
      category: FurnitureCategory.wall,
      price: 55,
      widthCells: 2,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/curtains.png',
      emoji: '🪟',
    ),

    // Bedroom
    const FurnitureItem(
      id: 'bed_double',
      name: 'Double Bed',
      description: 'A comfortable double bed',
      category: FurnitureCategory.bed,
      price: 200,
      widthCells: 3,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/bed_double.png',
      emoji: '🛏️',
    ),
    const FurnitureItem(
      id: 'bed_single',
      name: 'Single Bed',
      description: 'A cozy single bed',
      category: FurnitureCategory.bed,
      price: 120,
      widthCells: 2,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/bed_single.png',
      emoji: '🛏️',
    ),
    const FurnitureItem(
      id: 'nightstand',
      name: 'Nightstand',
      description: 'A bedside nightstand',
      category: FurnitureCategory.storage,
      price: 40,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/nightstand.png',
      emoji: '🛏️',
    ),
    const FurnitureItem(
      id: 'wardrobe',
      name: 'Wardrobe',
      description: 'A spacious wardrobe for your clothes',
      category: FurnitureCategory.storage,
      price: 180,
      widthCells: 3,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/wardrobe.png',
      emoji: '🚪',
    ),
    const FurnitureItem(
      id: 'dresser',
      name: 'Dresser',
      description: 'A dresser with mirror',
      category: FurnitureCategory.storage,
      price: 130,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/dresser.png',
      emoji: '🪞',
    ),
    const FurnitureItem(
      id: 'desk',
      name: 'Desk',
      description: 'A work desk',
      category: FurnitureCategory.table,
      price: 90,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/desk.png',
      emoji: '🪑',
    ),

    // Kitchen
    const FurnitureItem(
      id: 'fridge',
      name: 'Refrigerator',
      description: 'A modern refrigerator',
      category: FurnitureCategory.storage,
      price: 250,
      widthCells: 2,
      heightCells: 3,
      assetPath: 'assets/sprites/furniture/fridge.png',
      emoji: '🧊',
    ),
    const FurnitureItem(
      id: 'stove',
      name: 'Stove',
      description: 'A cooking stove with oven',
      category: FurnitureCategory.storage,
      price: 220,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/stove.png',
      emoji: '🔥',
    ),
    const FurnitureItem(
      id: 'kitchen_counter',
      name: 'Kitchen Counter',
      description: 'A kitchen counter with storage',
      category: FurnitureCategory.storage,
      price: 140,
      widthCells: 3,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/kitchen_counter.png',
      emoji: '🍳',
    ),
    const FurnitureItem(
      id: 'dining_table',
      name: 'Dining Table',
      description: 'A dining table with chairs',
      category: FurnitureCategory.table,
      price: 160,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/dining_table.png',
      emoji: '🍽️',
    ),
    const FurnitureItem(
      id: 'kitchen_cabinet',
      name: 'Kitchen Cabinet',
      description: 'A wall-mounted kitchen cabinet',
      category: FurnitureCategory.storage,
      price: 80,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/kitchen_cabinet.png',
      emoji: '🗄️',
    ),

    // Bathroom
    const FurnitureItem(
      id: 'bathtub',
      name: 'Bathtub',
      description: 'A relaxing bathtub',
      category: FurnitureCategory.decoration,
      price: 300,
      widthCells: 3,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/bathtub.png',
      emoji: '🛁',
    ),
    const FurnitureItem(
      id: 'toilet',
      name: 'Toilet',
      description: 'A modern toilet',
      category: FurnitureCategory.decoration,
      price: 100,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/toilet.png',
      emoji: '🚽',
    ),
    const FurnitureItem(
      id: 'sink_bathroom',
      name: 'Bathroom Sink',
      description: 'A bathroom sink with cabinet',
      category: FurnitureCategory.decoration,
      price: 120,
      widthCells: 2,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/sink_bathroom.png',
      emoji: '🚰',
    ),
    const FurnitureItem(
      id: 'shower',
      name: 'Shower',
      description: 'A modern shower cabin',
      category: FurnitureCategory.decoration,
      price: 280,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/shower.png',
      emoji: '🚿',
    ),

    // Decor
    const FurnitureItem(
      id: 'plant_large',
      name: 'Large Plant',
      description: 'A beautiful potted plant',
      category: FurnitureCategory.plant,
      price: 35,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/plant_large.png',
      emoji: '🪴',
    ),
    const FurnitureItem(
      id: 'plant_small',
      name: 'Small Plant',
      description: 'A cute small potted plant',
      category: FurnitureCategory.plant,
      price: 20,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/plant_small.png',
      emoji: '🌱',
    ),
    const FurnitureItem(
      id: 'vase',
      name: 'Decorative Vase',
      description: 'An elegant decorative vase',
      category: FurnitureCategory.decoration,
      price: 25,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/vase.png',
      emoji: '🏺',
    ),
    const FurnitureItem(
      id: 'painting',
      name: 'Wall Painting',
      description: 'A beautiful wall painting',
      category: FurnitureCategory.wall,
      price: 50,
      widthCells: 2,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/painting.png',
      emoji: '🖼️',
    ),
    const FurnitureItem(
      id: 'clock',
      name: 'Wall Clock',
      description: 'A stylish wall clock',
      category: FurnitureCategory.wall,
      price: 30,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/clock.png',
      emoji: '🕰️',
    ),
    const FurnitureItem(
      id: 'lamp_table',
      name: 'Table Lamp',
      description: 'A small table lamp',
      category: FurnitureCategory.lamp,
      price: 30,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/lamp_table.png',
      emoji: '💡',
    ),
    const FurnitureItem(
      id: 'candles',
      name: 'Candle Set',
      description: 'A decorative candle set',
      category: FurnitureCategory.decoration,
      price: 15,
      widthCells: 1,
      heightCells: 1,
      assetPath: 'assets/sprites/furniture/candles.png',
      emoji: '🕯️',
    ),
    const FurnitureItem(
      id: 'mirror',
      name: 'Wall Mirror',
      description: 'An elegant wall mirror',
      category: FurnitureCategory.wall,
      price: 45,
      widthCells: 1,
      heightCells: 2,
      assetPath: 'assets/sprites/furniture/mirror.png',
      emoji: '🪞',
    ),
  ];

  /// Get a furniture item by its ID
  static FurnitureItem? getById(String id) {
    try {
      return items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get furniture items by category
  static List<FurnitureItem> getByCategory(FurnitureCategory category) {
    return items.where((item) => item.category == category).toList();
  }

  /// Get the asset path for a furniture type
  static String? getAssetPathForType(FurnitureType3D type) {
    switch (type) {
      case FurnitureType3D.sofa:
        return 'assets/sprites/furniture/sofa_blue.png';
      case FurnitureType3D.armchair:
        return 'assets/sprites/furniture/armchair_orange.png';
      case FurnitureType3D.coffeeTable:
        return 'assets/sprites/furniture/coffee_table.png';
      case FurnitureType3D.diningTable:
        return 'assets/sprites/furniture/dining_table.png';
      case FurnitureType3D.bed:
        return 'assets/sprites/furniture/bed_double.png';
      case FurnitureType3D.desk:
        return 'assets/sprites/furniture/desk.png';
      case FurnitureType3D.bookshelf:
        return 'assets/sprites/furniture/bookshelf.png';
      case FurnitureType3D.plant:
        return 'assets/sprites/furniture/plant_large.png';
      case FurnitureType3D.floorLamp:
        return 'assets/sprites/furniture/floor_lamp.png';
      case FurnitureType3D.rug:
        return 'assets/sprites/furniture/rug_red.png';
      case FurnitureType3D.tv:
        return 'assets/sprites/furniture/tv_stand.png';
      case FurnitureType3D.cabinet:
        return 'assets/sprites/furniture/kitchen_cabinet.png';
      case FurnitureType3D.nightstand:
        return 'assets/sprites/furniture/nightstand.png';
      case FurnitureType3D.dresser:
        return 'assets/sprites/furniture/dresser.png';
      case FurnitureType3D.wallArt:
        return 'assets/sprites/furniture/painting.png';
    }
  }

  /// Convert FurnitureType3D to a FurnitureItem id
  static String typeToItemId(FurnitureType3D type) {
    switch (type) {
      case FurnitureType3D.sofa:
        return 'sofa_blue';
      case FurnitureType3D.armchair:
        return 'armchair_orange';
      case FurnitureType3D.coffeeTable:
        return 'coffee_table';
      case FurnitureType3D.diningTable:
        return 'dining_table';
      case FurnitureType3D.bed:
        return 'bed_double';
      case FurnitureType3D.desk:
        return 'desk';
      case FurnitureType3D.bookshelf:
        return 'bookshelf';
      case FurnitureType3D.plant:
        return 'plant_large';
      case FurnitureType3D.floorLamp:
        return 'floor_lamp';
      case FurnitureType3D.rug:
        return 'rug_red';
      case FurnitureType3D.tv:
        return 'tv_stand';
      case FurnitureType3D.cabinet:
        return 'kitchen_cabinet';
      case FurnitureType3D.nightstand:
        return 'nightstand';
      case FurnitureType3D.dresser:
        return 'dresser';
      case FurnitureType3D.wallArt:
        return 'painting';
    }
  }
}

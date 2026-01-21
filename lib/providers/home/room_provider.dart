import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../models/home/room.dart';
import '../../models/home/furniture_item.dart';
import '../../models/shop/shop_item.dart';
import '../../services/storage_service.dart';

// Current selected room ID
final selectedRoomIdProvider = StateProvider<String>((ref) => 'room_1');

// All rooms provider
final roomsProvider = StateNotifierProvider<RoomsNotifier, List<Room>>((ref) {
  return RoomsNotifier();
});

// Current selected room
final currentRoomProvider = Provider<Room?>((ref) {
  final rooms = ref.watch(roomsProvider);
  final selectedId = ref.watch(selectedRoomIdProvider);
  try {
    return rooms.firstWhere((r) => r.id == selectedId);
  } catch (_) {
    return rooms.isNotEmpty ? rooms.first : null;
  }
});

class RoomsNotifier extends StateNotifier<List<Room>> {
  final _storage = StorageService();

  RoomsNotifier() : super(DefaultRooms.all) {
    _loadRooms();
  }

  Future<void> _loadRooms() async {
    // TODO: Load saved room layouts from storage
    // For now, use defaults
    state = DefaultRooms.all;
  }

  void placeFurniture(String roomId, String furnitureId, int gridX, int gridY) {
    state = state.map((room) {
      if (room.id != roomId) return room;

      final furniture = FurnitureCatalog.getById(furnitureId);
      if (furniture == null) return room;

      // Check if placement is valid
      if (!_canPlace(room, furniture, gridX, gridY)) return room;

      final newItem = PlacedItem(
        instanceId: const Uuid().v4(),
        furnitureId: furnitureId,
        gridX: gridX,
        gridY: gridY,
      );

      return room.copyWith(
        placedItems: [...room.placedItems, newItem],
      );
    }).toList();

    _saveRooms();
  }

  void moveFurniture(
      String roomId, String instanceId, int newGridX, int newGridY) {
    state = state.map((room) {
      if (room.id != roomId) return room;

      final itemIndex =
          room.placedItems.indexWhere((i) => i.instanceId == instanceId);
      if (itemIndex == -1) return room;

      final item = room.placedItems[itemIndex];
      final furniture = FurnitureCatalog.getById(item.furnitureId);
      if (furniture == null) return room;

      // Check if new position is valid (excluding current item)
      final otherItems =
          room.placedItems.where((i) => i.instanceId != instanceId).toList();
      final tempRoom = room.copyWith(placedItems: otherItems);
      if (!_canPlace(tempRoom, furniture, newGridX, newGridY)) return room;

      final updatedItems = [...room.placedItems];
      updatedItems[itemIndex] = item.copyWith(
        gridX: newGridX,
        gridY: newGridY,
      );

      return room.copyWith(placedItems: updatedItems);
    }).toList();

    _saveRooms();
  }

  void rotateFurniture(String roomId, String instanceId) {
    state = state.map((room) {
      if (room.id != roomId) return room;

      final itemIndex =
          room.placedItems.indexWhere((i) => i.instanceId == instanceId);
      if (itemIndex == -1) return room;

      final item = room.placedItems[itemIndex];
      final newRotation = (item.rotation + 90) % 360;

      final updatedItems = [...room.placedItems];
      updatedItems[itemIndex] = item.copyWith(rotation: newRotation);

      return room.copyWith(placedItems: updatedItems);
    }).toList();

    _saveRooms();
  }

  void removeFurniture(String roomId, String instanceId) {
    state = state.map((room) {
      if (room.id != roomId) return room;

      return room.copyWith(
        placedItems:
            room.placedItems.where((i) => i.instanceId != instanceId).toList(),
      );
    }).toList();

    _saveRooms();
  }

  void unlockRoom(String roomId) {
    state = state.map((room) {
      if (room.id != roomId) return room;
      return room.copyWith(isUnlocked: true);
    }).toList();

    _saveRooms();
  }

  bool _canPlace(Room room, FurnitureItem furniture, int gridX, int gridY) {
    // Check bounds
    if (gridX < 0 ||
        gridY < 0 ||
        gridX + furniture.widthCells > room.gridWidth ||
        gridY + furniture.heightCells > room.gridHeight) {
      return false;
    }

    // Check collision with existing items
    for (final placed in room.placedItems) {
      final placedFurniture = FurnitureCatalog.getById(placed.furnitureId);
      if (placedFurniture == null) continue;

      // Check for overlap
      if (_rectanglesOverlap(
        gridX,
        gridY,
        furniture.widthCells,
        furniture.heightCells,
        placed.gridX,
        placed.gridY,
        placedFurniture.widthCells,
        placedFurniture.heightCells,
      )) {
        return false;
      }
    }

    return true;
  }

  bool _rectanglesOverlap(
    int x1,
    int y1,
    int w1,
    int h1,
    int x2,
    int y2,
    int w2,
    int h2,
  ) {
    return x1 < x2 + w2 && x1 + w1 > x2 && y1 < y2 + h2 && y1 + h1 > y2;
  }

  Future<void> _saveRooms() async {
    // TODO: Save to Hive storage
  }
}

// Edit mode provider
final isEditModeProvider = StateProvider<bool>((ref) => false);

// Selected furniture for placement
final selectedFurnitureIdProvider = StateProvider<String?>((ref) => null);

// Selected placed item for editing
final selectedPlacedItemProvider = StateProvider<String?>((ref) => null);

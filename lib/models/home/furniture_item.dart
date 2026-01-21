import 'package:freezed_annotation/freezed_annotation.dart';

part 'furniture_item.freezed.dart';
part 'furniture_item.g.dart';

enum FurnitureCategory {
  chair,
  table,
  sofa,
  bed,
  plant,
  lamp,
  decoration,
  storage,
  rug,
  wall,
}

@freezed
class FurnitureItem with _$FurnitureItem {
  const factory FurnitureItem({
    required String id,
    required String name,
    required String description,
    required FurnitureCategory category,
    required int price,
    required int widthCells,
    required int heightCells,
    String? assetPath,
    String? emoji, // For simple visual representation
    @Default(false) bool isSpecial,
    String? unlockRequirement,
    @Default(true) bool isAvailable,
  }) = _FurnitureItem;

  factory FurnitureItem.fromJson(Map<String, dynamic> json) =>
      _$FurnitureItemFromJson(json);
}

@freezed
class PlacedItem with _$PlacedItem {
  const factory PlacedItem({
    required String instanceId,
    required String furnitureId,
    required int gridX,
    required int gridY,
    @Default(0) int rotation, // 0, 90, 180, 270
    @Default(false) bool isFlipped,
  }) = _PlacedItem;

  factory PlacedItem.fromJson(Map<String, dynamic> json) =>
      _$PlacedItemFromJson(json);
}

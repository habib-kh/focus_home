// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'furniture_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FurnitureItemImpl _$$FurnitureItemImplFromJson(Map<String, dynamic> json) =>
    _$FurnitureItemImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      category: $enumDecode(_$FurnitureCategoryEnumMap, json['category']),
      price: (json['price'] as num).toInt(),
      widthCells: (json['widthCells'] as num).toInt(),
      heightCells: (json['heightCells'] as num).toInt(),
      assetPath: json['assetPath'] as String?,
      emoji: json['emoji'] as String?,
      isSpecial: json['isSpecial'] as bool? ?? false,
      unlockRequirement: json['unlockRequirement'] as String?,
      isAvailable: json['isAvailable'] as bool? ?? true,
    );

Map<String, dynamic> _$$FurnitureItemImplToJson(_$FurnitureItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'category': _$FurnitureCategoryEnumMap[instance.category]!,
      'price': instance.price,
      'widthCells': instance.widthCells,
      'heightCells': instance.heightCells,
      'assetPath': instance.assetPath,
      'emoji': instance.emoji,
      'isSpecial': instance.isSpecial,
      'unlockRequirement': instance.unlockRequirement,
      'isAvailable': instance.isAvailable,
    };

const _$FurnitureCategoryEnumMap = {
  FurnitureCategory.chair: 'chair',
  FurnitureCategory.table: 'table',
  FurnitureCategory.sofa: 'sofa',
  FurnitureCategory.bed: 'bed',
  FurnitureCategory.plant: 'plant',
  FurnitureCategory.lamp: 'lamp',
  FurnitureCategory.decoration: 'decoration',
  FurnitureCategory.storage: 'storage',
  FurnitureCategory.rug: 'rug',
  FurnitureCategory.wall: 'wall',
};

_$PlacedItemImpl _$$PlacedItemImplFromJson(Map<String, dynamic> json) =>
    _$PlacedItemImpl(
      instanceId: json['instanceId'] as String,
      furnitureId: json['furnitureId'] as String,
      gridX: (json['gridX'] as num).toInt(),
      gridY: (json['gridY'] as num).toInt(),
      rotation: (json['rotation'] as num?)?.toInt() ?? 0,
      isFlipped: json['isFlipped'] as bool? ?? false,
    );

Map<String, dynamic> _$$PlacedItemImplToJson(_$PlacedItemImpl instance) =>
    <String, dynamic>{
      'instanceId': instance.instanceId,
      'furnitureId': instance.furnitureId,
      'gridX': instance.gridX,
      'gridY': instance.gridY,
      'rotation': instance.rotation,
      'isFlipped': instance.isFlipped,
    };

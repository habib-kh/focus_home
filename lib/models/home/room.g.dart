// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoomImpl _$$RoomImplFromJson(Map<String, dynamic> json) => _$RoomImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      gridWidth: (json['gridWidth'] as num?)?.toInt() ?? 8,
      gridHeight: (json['gridHeight'] as num?)?.toInt() ?? 10,
      placedItems: (json['placedItems'] as List<dynamic>?)
              ?.map((e) => PlacedItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      isUnlocked: json['isUnlocked'] as bool? ?? true,
      unlockCost: (json['unlockCost'] as num?)?.toInt(),
      unlockAtTotalMinutes: (json['unlockAtTotalMinutes'] as num?)?.toInt(),
      backgroundColor: json['backgroundColor'] as String? ?? '#E8F5E9',
      floorColor: json['floorColor'] as String? ?? '#A5D6A7',
    );

Map<String, dynamic> _$$RoomImplToJson(_$RoomImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'gridWidth': instance.gridWidth,
      'gridHeight': instance.gridHeight,
      'placedItems': instance.placedItems,
      'isUnlocked': instance.isUnlocked,
      'unlockCost': instance.unlockCost,
      'unlockAtTotalMinutes': instance.unlockAtTotalMinutes,
      'backgroundColor': instance.backgroundColor,
      'floorColor': instance.floorColor,
    };

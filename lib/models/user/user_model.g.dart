// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String,
      email: json['email'] as String?,
      displayName: json['displayName'] as String?,
      coins: (json['coins'] as num?)?.toInt() ?? 0,
      totalFocusMinutes: (json['totalFocusMinutes'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      longestStreak: (json['longestStreak'] as num?)?.toInt() ?? 0,
      lastFocusDate: json['lastFocusDate'] == null
          ? null
          : DateTime.parse(json['lastFocusDate'] as String),
      ownedFurnitureIds: (json['ownedFurnitureIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      unlockedRoomIds: (json['unlockedRoomIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['room_1'],
      unlockedAchievements: (json['unlockedAchievements'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'displayName': instance.displayName,
      'coins': instance.coins,
      'totalFocusMinutes': instance.totalFocusMinutes,
      'currentStreak': instance.currentStreak,
      'longestStreak': instance.longestStreak,
      'lastFocusDate': instance.lastFocusDate?.toIso8601String(),
      'ownedFurnitureIds': instance.ownedFurnitureIds,
      'unlockedRoomIds': instance.unlockedRoomIds,
      'unlockedAchievements': instance.unlockedAchievements,
      'createdAt': instance.createdAt.toIso8601String(),
    };

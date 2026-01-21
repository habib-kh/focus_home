// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AchievementImpl _$$AchievementImplFromJson(Map<String, dynamic> json) =>
    _$AchievementImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      emoji: json['emoji'] as String,
      type: $enumDecode(_$AchievementTypeEnumMap, json['type']),
      targetValue: (json['targetValue'] as num).toInt(),
      rewardCoins: (json['rewardCoins'] as num?)?.toInt() ?? 0,
      rewardFurnitureId: json['rewardFurnitureId'] as String?,
    );

Map<String, dynamic> _$$AchievementImplToJson(_$AchievementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'emoji': instance.emoji,
      'type': _$AchievementTypeEnumMap[instance.type]!,
      'targetValue': instance.targetValue,
      'rewardCoins': instance.rewardCoins,
      'rewardFurnitureId': instance.rewardFurnitureId,
    };

const _$AchievementTypeEnumMap = {
  AchievementType.totalFocusMinutes: 'totalFocusMinutes',
  AchievementType.consecutiveDays: 'consecutiveDays',
  AchievementType.singleSession: 'singleSession',
  AchievementType.furnitureOwned: 'furnitureOwned',
  AchievementType.roomsDecorated: 'roomsDecorated',
  AchievementType.coinsEarned: 'coinsEarned',
};

_$UserAchievementImpl _$$UserAchievementImplFromJson(
        Map<String, dynamic> json) =>
    _$UserAchievementImpl(
      achievementId: json['achievementId'] as String,
      unlockedAt: DateTime.parse(json['unlockedAt'] as String),
      rewardClaimed: json['rewardClaimed'] as bool? ?? false,
    );

Map<String, dynamic> _$$UserAchievementImplToJson(
        _$UserAchievementImpl instance) =>
    <String, dynamic>{
      'achievementId': instance.achievementId,
      'unlockedAt': instance.unlockedAt.toIso8601String(),
      'rewardClaimed': instance.rewardClaimed,
    };

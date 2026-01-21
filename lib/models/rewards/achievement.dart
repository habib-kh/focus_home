import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievement.freezed.dart';
part 'achievement.g.dart';

enum AchievementType {
  totalFocusMinutes,
  consecutiveDays,
  singleSession,
  furnitureOwned,
  roomsDecorated,
  coinsEarned,
}

@freezed
class Achievement with _$Achievement {
  const factory Achievement({
    required String id,
    required String title,
    required String description,
    required String emoji,
    required AchievementType type,
    required int targetValue,
    @Default(0) int rewardCoins,
    String? rewardFurnitureId,
  }) = _Achievement;

  factory Achievement.fromJson(Map<String, dynamic> json) =>
      _$AchievementFromJson(json);
}

@freezed
class UserAchievement with _$UserAchievement {
  const factory UserAchievement({
    required String achievementId,
    required DateTime unlockedAt,
    @Default(false) bool rewardClaimed,
  }) = _UserAchievement;

  factory UserAchievement.fromJson(Map<String, dynamic> json) =>
      _$UserAchievementFromJson(json);
}

// All achievements in the app
class AchievementCatalog {
  static List<Achievement> get all => [
        // Focus time achievements
        const Achievement(
          id: 'focus_1h',
          title: 'Getting Started',
          description: 'Focus for a total of 1 hour',
          emoji: '🌱',
          type: AchievementType.totalFocusMinutes,
          targetValue: 60,
          rewardCoins: 50,
        ),
        const Achievement(
          id: 'focus_5h',
          title: 'Dedicated',
          description: 'Focus for a total of 5 hours',
          emoji: '🌿',
          type: AchievementType.totalFocusMinutes,
          targetValue: 300,
          rewardCoins: 100,
        ),
        const Achievement(
          id: 'focus_10h',
          title: 'Focus Master',
          description: 'Focus for a total of 10 hours',
          emoji: '🌳',
          type: AchievementType.totalFocusMinutes,
          targetValue: 600,
          rewardCoins: 200,
          rewardFurnitureId: 'special_1', // Trophy
        ),
        const Achievement(
          id: 'focus_25h',
          title: 'Unstoppable',
          description: 'Focus for a total of 25 hours',
          emoji: '🏔️',
          type: AchievementType.totalFocusMinutes,
          targetValue: 1500,
          rewardCoins: 500,
        ),
        const Achievement(
          id: 'focus_50h',
          title: 'Legendary',
          description: 'Focus for a total of 50 hours',
          emoji: '👑',
          type: AchievementType.totalFocusMinutes,
          targetValue: 3000,
          rewardCoins: 1000,
        ),

        // Streak achievements
        const Achievement(
          id: 'streak_3',
          title: 'On a Roll',
          description: 'Maintain a 3-day focus streak',
          emoji: '🔥',
          type: AchievementType.consecutiveDays,
          targetValue: 3,
          rewardCoins: 30,
        ),
        const Achievement(
          id: 'streak_7',
          title: 'Week Warrior',
          description: 'Maintain a 7-day focus streak',
          emoji: '💪',
          type: AchievementType.consecutiveDays,
          targetValue: 7,
          rewardCoins: 100,
          rewardFurnitureId: 'special_2', // Gold Star
        ),
        const Achievement(
          id: 'streak_14',
          title: 'Fortnight Fighter',
          description: 'Maintain a 14-day focus streak',
          emoji: '⚡',
          type: AchievementType.consecutiveDays,
          targetValue: 14,
          rewardCoins: 200,
        ),
        const Achievement(
          id: 'streak_30',
          title: 'Monthly Master',
          description: 'Maintain a 30-day focus streak',
          emoji: '🌟',
          type: AchievementType.consecutiveDays,
          targetValue: 30,
          rewardCoins: 500,
        ),

        // Single session achievements
        const Achievement(
          id: 'session_30',
          title: 'Half Hour Hero',
          description: 'Complete a 30-minute session',
          emoji: '⏱️',
          type: AchievementType.singleSession,
          targetValue: 30,
          rewardCoins: 20,
        ),
        const Achievement(
          id: 'session_60',
          title: 'Hour of Power',
          description: 'Complete a 60-minute session',
          emoji: '🎯',
          type: AchievementType.singleSession,
          targetValue: 60,
          rewardCoins: 50,
        ),
        const Achievement(
          id: 'session_90',
          title: 'Deep Focus',
          description: 'Complete a 90-minute session',
          emoji: '🧘',
          type: AchievementType.singleSession,
          targetValue: 90,
          rewardCoins: 100,
        ),
        const Achievement(
          id: 'session_120',
          title: 'Marathon Mind',
          description: 'Complete a 2-hour session',
          emoji: '🏃',
          type: AchievementType.singleSession,
          targetValue: 120,
          rewardCoins: 200,
        ),

        // Collection achievements
        const Achievement(
          id: 'furniture_5',
          title: 'Collector',
          description: 'Own 5 different furniture items',
          emoji: '🪑',
          type: AchievementType.furnitureOwned,
          targetValue: 5,
          rewardCoins: 50,
        ),
        const Achievement(
          id: 'furniture_10',
          title: 'Interior Designer',
          description: 'Own 10 different furniture items',
          emoji: '🛋️',
          type: AchievementType.furnitureOwned,
          targetValue: 10,
          rewardCoins: 100,
        ),
        const Achievement(
          id: 'furniture_20',
          title: 'Furniture Fanatic',
          description: 'Own 20 different furniture items',
          emoji: '🏠',
          type: AchievementType.furnitureOwned,
          targetValue: 20,
          rewardCoins: 250,
        ),

        // Coins achievements
        const Achievement(
          id: 'coins_500',
          title: 'Saver',
          description: 'Earn a total of 500 coins',
          emoji: '💰',
          type: AchievementType.coinsEarned,
          targetValue: 500,
          rewardCoins: 50,
        ),
        const Achievement(
          id: 'coins_2000',
          title: 'Wealthy',
          description: 'Earn a total of 2000 coins',
          emoji: '💎',
          type: AchievementType.coinsEarned,
          targetValue: 2000,
          rewardCoins: 100,
        ),
        const Achievement(
          id: 'coins_5000',
          title: 'Rich',
          description: 'Earn a total of 5000 coins',
          emoji: '🤑',
          type: AchievementType.coinsEarned,
          targetValue: 5000,
          rewardCoins: 250,
        ),
      ];

  static Achievement? getById(String id) {
    try {
      return all.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Achievement> getByType(AchievementType type) {
    return all.where((a) => a.type == type).toList();
  }
}

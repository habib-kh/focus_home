import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/rewards/achievement.dart';
import '../user/user_provider.dart';

// Provider for all achievements with unlock status
final achievementsProvider = Provider<List<AchievementWithProgress>>((ref) {
  final user = ref.watch(userProvider);
  if (user == null) return [];

  return AchievementCatalog.all.map((achievement) {
    final isUnlocked = user.unlockedAchievements.contains(achievement.id);
    final progress = _calculateProgress(achievement, user);

    return AchievementWithProgress(
      achievement: achievement,
      isUnlocked: isUnlocked,
      currentProgress: progress,
    );
  }).toList();
});

// Provider for unlocked achievements only
final unlockedAchievementsProvider = Provider<List<Achievement>>((ref) {
  final achievements = ref.watch(achievementsProvider);
  return achievements
      .where((a) => a.isUnlocked)
      .map((a) => a.achievement)
      .toList();
});

// Provider for locked achievements with progress
final lockedAchievementsProvider =
    Provider<List<AchievementWithProgress>>((ref) {
  final achievements = ref.watch(achievementsProvider);
  return achievements.where((a) => !a.isUnlocked).toList();
});

// Provider to check and unlock achievements
final achievementCheckerProvider = Provider<AchievementChecker>((ref) {
  return AchievementChecker(ref);
});

// Recently unlocked achievement for showing celebration
final recentlyUnlockedProvider = StateProvider<Achievement?>((ref) => null);

class AchievementWithProgress {
  final Achievement achievement;
  final bool isUnlocked;
  final int currentProgress;

  AchievementWithProgress({
    required this.achievement,
    required this.isUnlocked,
    required this.currentProgress,
  });

  double get progressPercent {
    if (isUnlocked) return 1.0;
    return (currentProgress / achievement.targetValue).clamp(0.0, 1.0);
  }

  String get progressText {
    if (isUnlocked) return 'Completed!';
    return '$currentProgress / ${achievement.targetValue}';
  }
}

int _calculateProgress(Achievement achievement, dynamic user) {
  switch (achievement.type) {
    case AchievementType.totalFocusMinutes:
      return user.totalFocusMinutes;
    case AchievementType.consecutiveDays:
      return user.longestStreak; // Use longest streak for progress display
    case AchievementType.singleSession:
      return 0; // This is checked at session completion
    case AchievementType.furnitureOwned:
      return user.ownedFurnitureIds.length;
    case AchievementType.roomsDecorated:
      return user.unlockedRoomIds.length;
    case AchievementType.coinsEarned:
      return user.coins + user.totalFocusMinutes; // Approximate total earned
  }
}

class AchievementChecker {
  final Ref _ref;

  AchievementChecker(this._ref);

  /// Check all achievements and unlock any that have been earned
  List<Achievement> checkAndUnlock() {
    final user = _ref.read(userProvider);
    if (user == null) return [];

    final newlyUnlocked = <Achievement>[];

    for (final achievement in AchievementCatalog.all) {
      // Skip if already unlocked
      if (user.unlockedAchievements.contains(achievement.id)) continue;

      // Check if achievement is earned
      if (_isAchievementEarned(achievement, user)) {
        _unlockAchievement(achievement);
        newlyUnlocked.add(achievement);
      }
    }

    // Show celebration for first newly unlocked achievement
    if (newlyUnlocked.isNotEmpty) {
      _ref.read(recentlyUnlockedProvider.notifier).state = newlyUnlocked.first;
    }

    return newlyUnlocked;
  }

  /// Check a specific single-session achievement
  void checkSingleSessionAchievement(int sessionMinutes) {
    final user = _ref.read(userProvider);
    if (user == null) return;

    final sessionAchievements =
        AchievementCatalog.getByType(AchievementType.singleSession);

    for (final achievement in sessionAchievements) {
      if (user.unlockedAchievements.contains(achievement.id)) continue;

      if (sessionMinutes >= achievement.targetValue) {
        _unlockAchievement(achievement);
        _ref.read(recentlyUnlockedProvider.notifier).state = achievement;
        break; // Only show one at a time
      }
    }
  }

  bool _isAchievementEarned(Achievement achievement, dynamic user) {
    switch (achievement.type) {
      case AchievementType.totalFocusMinutes:
        return user.totalFocusMinutes >= achievement.targetValue;
      case AchievementType.consecutiveDays:
        return user.longestStreak >= achievement.targetValue;
      case AchievementType.singleSession:
        return false; // Handled separately
      case AchievementType.furnitureOwned:
        return user.ownedFurnitureIds.length >= achievement.targetValue;
      case AchievementType.roomsDecorated:
        return user.unlockedRoomIds.length >= achievement.targetValue;
      case AchievementType.coinsEarned:
        // Approximate total coins ever earned
        final totalEarned = user.coins + user.totalFocusMinutes;
        return totalEarned >= achievement.targetValue;
    }
  }

  void _unlockAchievement(Achievement achievement) {
    final userNotifier = _ref.read(userProvider.notifier);

    // Add to unlocked list
    final user = _ref.read(userProvider);
    if (user == null) return;

    // Update user with new achievement
    userNotifier.addAchievement(achievement.id);

    // Give reward coins
    if (achievement.rewardCoins > 0) {
      userNotifier.addCoins(achievement.rewardCoins);
    }

    // Give reward furniture if any
    if (achievement.rewardFurnitureId != null) {
      userNotifier.addFurniture(achievement.rewardFurnitureId!);
    }
  }

  void clearRecentlyUnlocked() {
    _ref.read(recentlyUnlockedProvider.notifier).state = null;
  }
}

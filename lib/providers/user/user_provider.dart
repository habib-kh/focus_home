import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user/user_model.dart';
import '../../services/storage_service.dart';

final userProvider = StateNotifierProvider<UserNotifier, UserModel?>((ref) {
  return UserNotifier();
});

class UserNotifier extends StateNotifier<UserModel?> {
  final _storage = StorageService();

  UserNotifier() : super(null) {
    _loadUser();
  }

  Future<void> _loadUser() async {
    // Load from local storage only (offline mode)
    var user = await _storage.getUser();

    if (user == null) {
      user = UserModel.newUser('local_user');
    }

    // TEST MODE: Always give unlimited coins
    user = user.copyWith(coins: 999999);
    await _storage.saveUser(user);

    state = user;
  }

  // Debug: Add coins for testing
  void addTestCoins(int amount) {
    if (state == null) return;
    state = state!.copyWith(coins: state!.coins + amount);
    _saveUser();
  }

  void addCoins(int amount) {
    if (state == null) return;
    state = state!.copyWith(coins: state!.coins + amount);
    _saveUser();
  }

  void addFocusMinutes(int minutes) {
    if (state == null) return;
    state = state!.copyWith(
      totalFocusMinutes: state!.totalFocusMinutes + minutes,
      lastFocusDate: DateTime.now(),
    );
    _updateStreak();
    _saveUser();
  }

  void _updateStreak() {
    if (state == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastFocus = state!.lastFocusDate;

    if (lastFocus == null) {
      // First focus session
      state = state!.copyWith(
        currentStreak: 1,
        longestStreak: 1,
      );
      return;
    }

    final lastFocusDay =
        DateTime(lastFocus.year, lastFocus.month, lastFocus.day);
    final difference = today.difference(lastFocusDay).inDays;

    if (difference == 0) {
      // Same day, no change
      return;
    } else if (difference == 1) {
      // Consecutive day
      final newStreak = state!.currentStreak + 1;
      state = state!.copyWith(
        currentStreak: newStreak,
        longestStreak:
            newStreak > state!.longestStreak ? newStreak : state!.longestStreak,
      );
    } else {
      // Streak broken
      state = state!.copyWith(currentStreak: 1);
    }
  }

  void spendCoins(int amount) {
    if (state == null || state!.coins < amount) return;
    state = state!.copyWith(coins: state!.coins - amount);
    _saveUser();
  }

  void addFurniture(String furnitureId) {
    if (state == null) return;
    if (state!.ownedFurnitureIds.contains(furnitureId)) return;

    state = state!.copyWith(
      ownedFurnitureIds: [...state!.ownedFurnitureIds, furnitureId],
    );
    _saveUser();
  }

  void addAchievement(String achievementId) {
    if (state == null) return;
    if (state!.unlockedAchievements.contains(achievementId)) return;

    state = state!.copyWith(
      unlockedAchievements: [...state!.unlockedAchievements, achievementId],
    );
    _saveUser();
  }

  Future<void> _saveUser() async {
    if (state != null) {
      await _storage.saveUser(state!);
    }
  }
}

// Convenience providers
final userCoinsProvider = Provider<int>((ref) {
  return ref.watch(userProvider)?.coins ?? 0;
});

final userTotalFocusMinutesProvider = Provider<int>((ref) {
  return ref.watch(userProvider)?.totalFocusMinutes ?? 0;
});

final userStreakProvider = Provider<int>((ref) {
  return ref.watch(userProvider)?.currentStreak ?? 0;
});

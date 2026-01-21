import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user/user_model.dart';
import '../models/timer/focus_session.dart';
import '../models/home/room.dart';
import '../repositories/user_repository.dart';
import 'storage_service.dart';

class SyncService {
  final UserRepository _userRepository;
  final StorageService _storageService;

  SyncService(this._userRepository, this._storageService);

  /// Sync local data to cloud when user signs in
  Future<void> syncToCloud(String userId) async {
    // Get local user data
    final localUser = await _storageService.loadUser();
    if (localUser == null) return;

    // Get cloud user data
    final cloudUser = await _userRepository.getUser(userId);

    if (cloudUser == null) {
      // No cloud data, upload local data
      final userToUpload = localUser.copyWith(id: userId);
      await _userRepository.saveUser(userToUpload);
    } else {
      // Merge data - take the higher values
      final mergedUser = _mergeUsers(localUser, cloudUser, userId);
      await _userRepository.saveUser(mergedUser);
      await _storageService.saveUser(mergedUser);
    }

    // Sync sessions
    final localSessions = await _storageService.loadSessions();
    for (final session in localSessions) {
      await _userRepository.saveSession(userId, session);
    }
  }

  /// Sync cloud data to local when user signs in
  Future<UserModel?> syncFromCloud(String userId) async {
    final cloudUser = await _userRepository.getUser(userId);
    if (cloudUser != null) {
      await _storageService.saveUser(cloudUser);

      // Sync rooms
      final cloudRooms = await _userRepository.getRooms(userId);
      for (final room in cloudRooms) {
        await _storageService.saveRoom(room);
      }

      // Sync sessions
      final cloudSessions = await _userRepository.getSessions(userId);
      for (final session in cloudSessions) {
        await _storageService.saveSession(session);
      }
    }
    return cloudUser;
  }

  /// Merge two user profiles, taking the better values
  UserModel _mergeUsers(UserModel local, UserModel cloud, String userId) {
    return UserModel(
      id: userId,
      email: cloud.email.isNotEmpty ? cloud.email : local.email,
      displayName: cloud.displayName ?? local.displayName,
      coins: local.coins > cloud.coins ? local.coins : cloud.coins,
      totalFocusMinutes: local.totalFocusMinutes > cloud.totalFocusMinutes
          ? local.totalFocusMinutes
          : cloud.totalFocusMinutes,
      currentStreak: local.currentStreak > cloud.currentStreak
          ? local.currentStreak
          : cloud.currentStreak,
      longestStreak: local.longestStreak > cloud.longestStreak
          ? local.longestStreak
          : cloud.longestStreak,
      lastFocusDate: _laterDate(local.lastFocusDate, cloud.lastFocusDate),
      ownedFurnitureIds: _mergeStringLists(
        local.ownedFurnitureIds,
        cloud.ownedFurnitureIds,
      ),
      unlockedRoomIds: _mergeStringLists(
        local.unlockedRoomIds,
        cloud.unlockedRoomIds,
      ),
      unlockedAchievements: _mergeStringLists(
        local.unlockedAchievements,
        cloud.unlockedAchievements,
      ),
      createdAt: local.createdAt.isBefore(cloud.createdAt)
          ? local.createdAt
          : cloud.createdAt,
    );
  }

  DateTime? _laterDate(DateTime? a, DateTime? b) {
    if (a == null) return b;
    if (b == null) return a;
    return a.isAfter(b) ? a : b;
  }

  List<String> _mergeStringLists(List<String> a, List<String> b) {
    return {...a, ...b}.toList();
  }

  /// Save session to both local and cloud
  Future<void> saveSession(String? userId, FocusSession session) async {
    await _storageService.saveSession(session);
    if (userId != null) {
      await _userRepository.saveSession(userId, session);
    }
  }

  /// Save room to both local and cloud
  Future<void> saveRoom(String? userId, Room room) async {
    await _storageService.saveRoom(room);
    if (userId != null) {
      await _userRepository.saveRoom(userId, room);
    }
  }

  /// Save user to both local and cloud
  Future<void> saveUser(UserModel user) async {
    await _storageService.saveUser(user);
    if (user.id.isNotEmpty) {
      await _userRepository.saveUser(user);
    }
  }
}

// Provider
final syncServiceProvider = Provider<SyncService>((ref) {
  return SyncService(
    UserRepository(),
    StorageService(),
  );
});

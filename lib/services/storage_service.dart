import 'package:hive_flutter/hive_flutter.dart';
import '../models/user/user_model.dart';
import '../models/timer/focus_session.dart';

class StorageService {
  static const String _userBoxName = 'user_box';
  static const String _sessionsBoxName = 'sessions_box';
  static const String _settingsBoxName = 'settings_box';

  static const String _userKey = 'current_user';

  late Box<Map> _userBox;
  late Box<Map> _sessionsBox;
  late Box _settingsBox;

  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  Future<void> init() async {
    await Hive.initFlutter();

    _userBox = await Hive.openBox<Map>(_userBoxName);
    _sessionsBox = await Hive.openBox<Map>(_sessionsBoxName);
    _settingsBox = await Hive.openBox(_settingsBoxName);
  }

  // User operations
  Future<UserModel?> getUser() async {
    final data = _userBox.get(_userKey);
    if (data == null) return null;
    return UserModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> saveUser(UserModel user) async {
    await _userBox.put(_userKey, user.toJson());
  }

  Future<void> updateUserCoins(int coins) async {
    final user = await getUser();
    if (user != null) {
      await saveUser(user.copyWith(coins: coins));
    }
  }

  // Session operations
  Future<void> saveSession(FocusSession session) async {
    await _sessionsBox.put(session.id, session.toJson());
  }

  Future<List<FocusSession>> getAllSessions() async {
    return _sessionsBox.values
        .map((data) => FocusSession.fromJson(Map<String, dynamic>.from(data)))
        .toList();
  }

  Future<List<FocusSession>> getSessionsForDate(DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final allSessions = await getAllSessions();
    return allSessions.where((session) {
      return session.startTime.isAfter(startOfDay) &&
          session.startTime.isBefore(endOfDay);
    }).toList();
  }

  // Settings operations
  Future<int> getSelectedDuration() async {
    return _settingsBox.get('selected_duration', defaultValue: 25);
  }

  Future<void> setSelectedDuration(int minutes) async {
    await _settingsBox.put('selected_duration', minutes);
  }

  // Clear all data (for testing/reset)
  Future<void> clearAll() async {
    await _userBox.clear();
    await _sessionsBox.clear();
    await _settingsBox.clear();
  }
}

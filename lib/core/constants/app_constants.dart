class AppConstants {
  AppConstants._();

  // Timer presets (in minutes)
  static const List<int> timerPresets = [15, 25, 45, 60];
  static const int defaultTimerMinutes = 25;
  static const int minCustomMinutes = 5;
  static const int maxCustomMinutes = 180;

  // Rewards
  static const int coinsPerMinute = 1;
  static const double streakBonusMultiplier = 1.5;

  // Grid system for room editor
  static const int defaultGridWidth = 8;
  static const int defaultGridHeight = 10;

  // App info
  static const String appName = 'FocusHome';
  static const String appVersion = '1.0.0';
}

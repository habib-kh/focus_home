import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../core/constants/app_constants.dart';
import '../../models/timer/focus_session.dart';
import '../../services/storage_service.dart';
import 'timer_state.dart';

final timerProvider = StateNotifierProvider<TimerNotifier, TimerState>((ref) {
  return TimerNotifier(ref);
});

class TimerNotifier extends StateNotifier<TimerState> with WidgetsBindingObserver {
  final Ref _ref;
  final _storage = StorageService();
  Timer? _timer;
  DateTime? _sessionStartTime;
  String? _currentSessionId;
  bool _isInForeground = true;

  TimerNotifier(this._ref) : super(const TimerState()) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (this.state.isRunning) {
      if (state == AppLifecycleState.paused ||
          state == AppLifecycleState.inactive ||
          state == AppLifecycleState.detached) {
        // App went to background during focus session - FAIL!
        _isInForeground = false;
        _failSession('Left app during focus session');
      } else if (state == AppLifecycleState.resumed) {
        _isInForeground = true;
      }
    }
  }

  void startSession(int durationMinutes) {
    if (state.isRunning) return;

    final totalSeconds = durationMinutes * 60;
    final earnableCoins = durationMinutes * AppConstants.coinsPerMinute;

    _sessionStartTime = DateTime.now();
    _currentSessionId = const Uuid().v4();
    _isInForeground = true;

    state = TimerState(
      status: TimerStatus.running,
      totalSeconds: totalSeconds,
      remainingSeconds: totalSeconds,
      earnableCoins: earnableCoins,
      startTime: _sessionStartTime,
    );

    // Keep screen awake
    WakelockPlus.enable();

    // Start countdown timer
    _timer = Timer.periodic(const Duration(seconds: 1), _onTick);
  }

  void _onTick(Timer timer) {
    if (!_isInForeground) {
      _failSession('Left app during focus session');
      return;
    }

    if (state.remainingSeconds <= 1) {
      _completeSession();
    } else {
      state = state.copyWith(
        remainingSeconds: state.remainingSeconds - 1,
      );
    }
  }

  void _completeSession() {
    _timer?.cancel();
    WakelockPlus.disable();

    final earnedCoins = state.earnableCoins;

    state = state.copyWith(
      status: TimerStatus.completed,
      remainingSeconds: 0,
    );

    // TODO: Save session to storage and add coins to user
    _saveSession(
      FocusSession(
        id: _currentSessionId!,
        plannedDurationMinutes: state.totalSeconds ~/ 60,
        startTime: _sessionStartTime!,
        endTime: DateTime.now(),
        status: FocusSessionStatus.completed,
        earnedCoins: earnedCoins,
      ),
    );
  }

  void _failSession(String reason) {
    _timer?.cancel();
    WakelockPlus.disable();

    state = state.copyWith(
      status: TimerStatus.failed,
      failureReason: reason,
    );

    // Save failed session with 0 coins
    _saveSession(
      FocusSession(
        id: _currentSessionId!,
        plannedDurationMinutes: state.totalSeconds ~/ 60,
        startTime: _sessionStartTime!,
        endTime: DateTime.now(),
        status: FocusSessionStatus.failed,
        earnedCoins: 0,
        wasInterrupted: true,
        interruptionReason: reason,
      ),
    );
  }

  void cancelSession() {
    if (!state.isRunning) return;
    _failSession('Session cancelled by user');
  }

  void reset() {
    _timer?.cancel();
    WakelockPlus.disable();
    _sessionStartTime = null;
    _currentSessionId = null;
    state = const TimerState();
  }

  Future<void> _saveSession(FocusSession session) async {
    await _storage.saveSession(session);
    debugPrint('Session saved: ${session.status}, coins: ${session.earnedCoins}');
  }
}

// Provider for selected duration
final selectedDurationProvider = StateProvider<int>((ref) {
  return AppConstants.defaultTimerMinutes;
});

// Provider for calculating earnable coins
final earnableCoinsProvider = Provider<int>((ref) {
  final duration = ref.watch(selectedDurationProvider);
  return duration * AppConstants.coinsPerMinute;
});

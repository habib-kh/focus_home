import 'package:freezed_annotation/freezed_annotation.dart';

part 'timer_state.freezed.dart';

enum TimerStatus {
  idle,
  running,
  completed,
  failed,
}

@freezed
class TimerState with _$TimerState {
  const TimerState._();

  const factory TimerState({
    @Default(TimerStatus.idle) TimerStatus status,
    @Default(0) int totalSeconds,
    @Default(0) int remainingSeconds,
    @Default(0) int earnableCoins,
    DateTime? startTime,
    String? failureReason,
  }) = _TimerState;

  bool get isIdle => status == TimerStatus.idle;
  bool get isRunning => status == TimerStatus.running;
  bool get isCompleted => status == TimerStatus.completed;
  bool get isFailed => status == TimerStatus.failed;

  int get elapsedSeconds => totalSeconds - remainingSeconds;
  double get progress =>
      totalSeconds > 0 ? elapsedSeconds / totalSeconds : 0.0;

  Duration get remainingDuration => Duration(seconds: remainingSeconds);
  Duration get totalDuration => Duration(seconds: totalSeconds);
}

import 'package:freezed_annotation/freezed_annotation.dart';

part 'focus_session.freezed.dart';
part 'focus_session.g.dart';

enum FocusSessionStatus {
  inProgress,
  completed,
  failed,
  cancelled,
}

@freezed
class FocusSession with _$FocusSession {
  const factory FocusSession({
    required String id,
    required int plannedDurationMinutes,
    required DateTime startTime,
    DateTime? endTime,
    @Default(FocusSessionStatus.inProgress) FocusSessionStatus status,
    @Default(0) int earnedCoins,
    @Default(false) bool wasInterrupted,
    String? interruptionReason,
  }) = _FocusSession;

  factory FocusSession.fromJson(Map<String, dynamic> json) =>
      _$FocusSessionFromJson(json);
}

@freezed
class TimerPreset with _$TimerPreset {
  const factory TimerPreset({
    required int minutes,
    required String label,
    @Default(false) bool isCustom,
  }) = _TimerPreset;

  factory TimerPreset.fromJson(Map<String, dynamic> json) =>
      _$TimerPresetFromJson(json);
}

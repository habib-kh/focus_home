// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'focus_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FocusSessionImpl _$$FocusSessionImplFromJson(Map<String, dynamic> json) =>
    _$FocusSessionImpl(
      id: json['id'] as String,
      plannedDurationMinutes: (json['plannedDurationMinutes'] as num).toInt(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      status:
          $enumDecodeNullable(_$FocusSessionStatusEnumMap, json['status']) ??
              FocusSessionStatus.inProgress,
      earnedCoins: (json['earnedCoins'] as num?)?.toInt() ?? 0,
      wasInterrupted: json['wasInterrupted'] as bool? ?? false,
      interruptionReason: json['interruptionReason'] as String?,
    );

Map<String, dynamic> _$$FocusSessionImplToJson(_$FocusSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'plannedDurationMinutes': instance.plannedDurationMinutes,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'status': _$FocusSessionStatusEnumMap[instance.status]!,
      'earnedCoins': instance.earnedCoins,
      'wasInterrupted': instance.wasInterrupted,
      'interruptionReason': instance.interruptionReason,
    };

const _$FocusSessionStatusEnumMap = {
  FocusSessionStatus.inProgress: 'inProgress',
  FocusSessionStatus.completed: 'completed',
  FocusSessionStatus.failed: 'failed',
  FocusSessionStatus.cancelled: 'cancelled',
};

_$TimerPresetImpl _$$TimerPresetImplFromJson(Map<String, dynamic> json) =>
    _$TimerPresetImpl(
      minutes: (json['minutes'] as num).toInt(),
      label: json['label'] as String,
      isCustom: json['isCustom'] as bool? ?? false,
    );

Map<String, dynamic> _$$TimerPresetImplToJson(_$TimerPresetImpl instance) =>
    <String, dynamic>{
      'minutes': instance.minutes,
      'label': instance.label,
      'isCustom': instance.isCustom,
    };

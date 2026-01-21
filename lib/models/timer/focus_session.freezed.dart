// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FocusSession _$FocusSessionFromJson(Map<String, dynamic> json) {
  return _FocusSession.fromJson(json);
}

/// @nodoc
mixin _$FocusSession {
  String get id => throw _privateConstructorUsedError;
  int get plannedDurationMinutes => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  DateTime? get endTime => throw _privateConstructorUsedError;
  FocusSessionStatus get status => throw _privateConstructorUsedError;
  int get earnedCoins => throw _privateConstructorUsedError;
  bool get wasInterrupted => throw _privateConstructorUsedError;
  String? get interruptionReason => throw _privateConstructorUsedError;

  /// Serializes this FocusSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FocusSessionCopyWith<FocusSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FocusSessionCopyWith<$Res> {
  factory $FocusSessionCopyWith(
          FocusSession value, $Res Function(FocusSession) then) =
      _$FocusSessionCopyWithImpl<$Res, FocusSession>;
  @useResult
  $Res call(
      {String id,
      int plannedDurationMinutes,
      DateTime startTime,
      DateTime? endTime,
      FocusSessionStatus status,
      int earnedCoins,
      bool wasInterrupted,
      String? interruptionReason});
}

/// @nodoc
class _$FocusSessionCopyWithImpl<$Res, $Val extends FocusSession>
    implements $FocusSessionCopyWith<$Res> {
  _$FocusSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? plannedDurationMinutes = null,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? status = null,
    Object? earnedCoins = null,
    Object? wasInterrupted = null,
    Object? interruptionReason = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      plannedDurationMinutes: null == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as FocusSessionStatus,
      earnedCoins: null == earnedCoins
          ? _value.earnedCoins
          : earnedCoins // ignore: cast_nullable_to_non_nullable
              as int,
      wasInterrupted: null == wasInterrupted
          ? _value.wasInterrupted
          : wasInterrupted // ignore: cast_nullable_to_non_nullable
              as bool,
      interruptionReason: freezed == interruptionReason
          ? _value.interruptionReason
          : interruptionReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FocusSessionImplCopyWith<$Res>
    implements $FocusSessionCopyWith<$Res> {
  factory _$$FocusSessionImplCopyWith(
          _$FocusSessionImpl value, $Res Function(_$FocusSessionImpl) then) =
      __$$FocusSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      int plannedDurationMinutes,
      DateTime startTime,
      DateTime? endTime,
      FocusSessionStatus status,
      int earnedCoins,
      bool wasInterrupted,
      String? interruptionReason});
}

/// @nodoc
class __$$FocusSessionImplCopyWithImpl<$Res>
    extends _$FocusSessionCopyWithImpl<$Res, _$FocusSessionImpl>
    implements _$$FocusSessionImplCopyWith<$Res> {
  __$$FocusSessionImplCopyWithImpl(
      _$FocusSessionImpl _value, $Res Function(_$FocusSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? plannedDurationMinutes = null,
    Object? startTime = null,
    Object? endTime = freezed,
    Object? status = null,
    Object? earnedCoins = null,
    Object? wasInterrupted = null,
    Object? interruptionReason = freezed,
  }) {
    return _then(_$FocusSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      plannedDurationMinutes: null == plannedDurationMinutes
          ? _value.plannedDurationMinutes
          : plannedDurationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endTime: freezed == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as FocusSessionStatus,
      earnedCoins: null == earnedCoins
          ? _value.earnedCoins
          : earnedCoins // ignore: cast_nullable_to_non_nullable
              as int,
      wasInterrupted: null == wasInterrupted
          ? _value.wasInterrupted
          : wasInterrupted // ignore: cast_nullable_to_non_nullable
              as bool,
      interruptionReason: freezed == interruptionReason
          ? _value.interruptionReason
          : interruptionReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FocusSessionImpl implements _FocusSession {
  const _$FocusSessionImpl(
      {required this.id,
      required this.plannedDurationMinutes,
      required this.startTime,
      this.endTime,
      this.status = FocusSessionStatus.inProgress,
      this.earnedCoins = 0,
      this.wasInterrupted = false,
      this.interruptionReason});

  factory _$FocusSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FocusSessionImplFromJson(json);

  @override
  final String id;
  @override
  final int plannedDurationMinutes;
  @override
  final DateTime startTime;
  @override
  final DateTime? endTime;
  @override
  @JsonKey()
  final FocusSessionStatus status;
  @override
  @JsonKey()
  final int earnedCoins;
  @override
  @JsonKey()
  final bool wasInterrupted;
  @override
  final String? interruptionReason;

  @override
  String toString() {
    return 'FocusSession(id: $id, plannedDurationMinutes: $plannedDurationMinutes, startTime: $startTime, endTime: $endTime, status: $status, earnedCoins: $earnedCoins, wasInterrupted: $wasInterrupted, interruptionReason: $interruptionReason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FocusSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.plannedDurationMinutes, plannedDurationMinutes) ||
                other.plannedDurationMinutes == plannedDurationMinutes) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.earnedCoins, earnedCoins) ||
                other.earnedCoins == earnedCoins) &&
            (identical(other.wasInterrupted, wasInterrupted) ||
                other.wasInterrupted == wasInterrupted) &&
            (identical(other.interruptionReason, interruptionReason) ||
                other.interruptionReason == interruptionReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      plannedDurationMinutes,
      startTime,
      endTime,
      status,
      earnedCoins,
      wasInterrupted,
      interruptionReason);

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FocusSessionImplCopyWith<_$FocusSessionImpl> get copyWith =>
      __$$FocusSessionImplCopyWithImpl<_$FocusSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FocusSessionImplToJson(
      this,
    );
  }
}

abstract class _FocusSession implements FocusSession {
  const factory _FocusSession(
      {required final String id,
      required final int plannedDurationMinutes,
      required final DateTime startTime,
      final DateTime? endTime,
      final FocusSessionStatus status,
      final int earnedCoins,
      final bool wasInterrupted,
      final String? interruptionReason}) = _$FocusSessionImpl;

  factory _FocusSession.fromJson(Map<String, dynamic> json) =
      _$FocusSessionImpl.fromJson;

  @override
  String get id;
  @override
  int get plannedDurationMinutes;
  @override
  DateTime get startTime;
  @override
  DateTime? get endTime;
  @override
  FocusSessionStatus get status;
  @override
  int get earnedCoins;
  @override
  bool get wasInterrupted;
  @override
  String? get interruptionReason;

  /// Create a copy of FocusSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FocusSessionImplCopyWith<_$FocusSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimerPreset _$TimerPresetFromJson(Map<String, dynamic> json) {
  return _TimerPreset.fromJson(json);
}

/// @nodoc
mixin _$TimerPreset {
  int get minutes => throw _privateConstructorUsedError;
  String get label => throw _privateConstructorUsedError;
  bool get isCustom => throw _privateConstructorUsedError;

  /// Serializes this TimerPreset to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimerPreset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimerPresetCopyWith<TimerPreset> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimerPresetCopyWith<$Res> {
  factory $TimerPresetCopyWith(
          TimerPreset value, $Res Function(TimerPreset) then) =
      _$TimerPresetCopyWithImpl<$Res, TimerPreset>;
  @useResult
  $Res call({int minutes, String label, bool isCustom});
}

/// @nodoc
class _$TimerPresetCopyWithImpl<$Res, $Val extends TimerPreset>
    implements $TimerPresetCopyWith<$Res> {
  _$TimerPresetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimerPreset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minutes = null,
    Object? label = null,
    Object? isCustom = null,
  }) {
    return _then(_value.copyWith(
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      isCustom: null == isCustom
          ? _value.isCustom
          : isCustom // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TimerPresetImplCopyWith<$Res>
    implements $TimerPresetCopyWith<$Res> {
  factory _$$TimerPresetImplCopyWith(
          _$TimerPresetImpl value, $Res Function(_$TimerPresetImpl) then) =
      __$$TimerPresetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int minutes, String label, bool isCustom});
}

/// @nodoc
class __$$TimerPresetImplCopyWithImpl<$Res>
    extends _$TimerPresetCopyWithImpl<$Res, _$TimerPresetImpl>
    implements _$$TimerPresetImplCopyWith<$Res> {
  __$$TimerPresetImplCopyWithImpl(
      _$TimerPresetImpl _value, $Res Function(_$TimerPresetImpl) _then)
      : super(_value, _then);

  /// Create a copy of TimerPreset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minutes = null,
    Object? label = null,
    Object? isCustom = null,
  }) {
    return _then(_$TimerPresetImpl(
      minutes: null == minutes
          ? _value.minutes
          : minutes // ignore: cast_nullable_to_non_nullable
              as int,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      isCustom: null == isCustom
          ? _value.isCustom
          : isCustom // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TimerPresetImpl implements _TimerPreset {
  const _$TimerPresetImpl(
      {required this.minutes, required this.label, this.isCustom = false});

  factory _$TimerPresetImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimerPresetImplFromJson(json);

  @override
  final int minutes;
  @override
  final String label;
  @override
  @JsonKey()
  final bool isCustom;

  @override
  String toString() {
    return 'TimerPreset(minutes: $minutes, label: $label, isCustom: $isCustom)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimerPresetImpl &&
            (identical(other.minutes, minutes) || other.minutes == minutes) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.isCustom, isCustom) ||
                other.isCustom == isCustom));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, minutes, label, isCustom);

  /// Create a copy of TimerPreset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimerPresetImplCopyWith<_$TimerPresetImpl> get copyWith =>
      __$$TimerPresetImplCopyWithImpl<_$TimerPresetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimerPresetImplToJson(
      this,
    );
  }
}

abstract class _TimerPreset implements TimerPreset {
  const factory _TimerPreset(
      {required final int minutes,
      required final String label,
      final bool isCustom}) = _$TimerPresetImpl;

  factory _TimerPreset.fromJson(Map<String, dynamic> json) =
      _$TimerPresetImpl.fromJson;

  @override
  int get minutes;
  @override
  String get label;
  @override
  bool get isCustom;

  /// Create a copy of TimerPreset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimerPresetImplCopyWith<_$TimerPresetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Room _$RoomFromJson(Map<String, dynamic> json) {
  return _Room.fromJson(json);
}

/// @nodoc
mixin _$Room {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get gridWidth => throw _privateConstructorUsedError;
  int get gridHeight => throw _privateConstructorUsedError;
  List<PlacedItem> get placedItems => throw _privateConstructorUsedError;
  bool get isUnlocked => throw _privateConstructorUsedError;
  int? get unlockCost => throw _privateConstructorUsedError;
  int? get unlockAtTotalMinutes => throw _privateConstructorUsedError;
  String get backgroundColor => throw _privateConstructorUsedError;
  String get floorColor => throw _privateConstructorUsedError;

  /// Serializes this Room to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoomCopyWith<Room> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoomCopyWith<$Res> {
  factory $RoomCopyWith(Room value, $Res Function(Room) then) =
      _$RoomCopyWithImpl<$Res, Room>;
  @useResult
  $Res call(
      {String id,
      String name,
      int gridWidth,
      int gridHeight,
      List<PlacedItem> placedItems,
      bool isUnlocked,
      int? unlockCost,
      int? unlockAtTotalMinutes,
      String backgroundColor,
      String floorColor});
}

/// @nodoc
class _$RoomCopyWithImpl<$Res, $Val extends Room>
    implements $RoomCopyWith<$Res> {
  _$RoomCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? gridWidth = null,
    Object? gridHeight = null,
    Object? placedItems = null,
    Object? isUnlocked = null,
    Object? unlockCost = freezed,
    Object? unlockAtTotalMinutes = freezed,
    Object? backgroundColor = null,
    Object? floorColor = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gridWidth: null == gridWidth
          ? _value.gridWidth
          : gridWidth // ignore: cast_nullable_to_non_nullable
              as int,
      gridHeight: null == gridHeight
          ? _value.gridHeight
          : gridHeight // ignore: cast_nullable_to_non_nullable
              as int,
      placedItems: null == placedItems
          ? _value.placedItems
          : placedItems // ignore: cast_nullable_to_non_nullable
              as List<PlacedItem>,
      isUnlocked: null == isUnlocked
          ? _value.isUnlocked
          : isUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      unlockCost: freezed == unlockCost
          ? _value.unlockCost
          : unlockCost // ignore: cast_nullable_to_non_nullable
              as int?,
      unlockAtTotalMinutes: freezed == unlockAtTotalMinutes
          ? _value.unlockAtTotalMinutes
          : unlockAtTotalMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      backgroundColor: null == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String,
      floorColor: null == floorColor
          ? _value.floorColor
          : floorColor // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoomImplCopyWith<$Res> implements $RoomCopyWith<$Res> {
  factory _$$RoomImplCopyWith(
          _$RoomImpl value, $Res Function(_$RoomImpl) then) =
      __$$RoomImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      int gridWidth,
      int gridHeight,
      List<PlacedItem> placedItems,
      bool isUnlocked,
      int? unlockCost,
      int? unlockAtTotalMinutes,
      String backgroundColor,
      String floorColor});
}

/// @nodoc
class __$$RoomImplCopyWithImpl<$Res>
    extends _$RoomCopyWithImpl<$Res, _$RoomImpl>
    implements _$$RoomImplCopyWith<$Res> {
  __$$RoomImplCopyWithImpl(_$RoomImpl _value, $Res Function(_$RoomImpl) _then)
      : super(_value, _then);

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? gridWidth = null,
    Object? gridHeight = null,
    Object? placedItems = null,
    Object? isUnlocked = null,
    Object? unlockCost = freezed,
    Object? unlockAtTotalMinutes = freezed,
    Object? backgroundColor = null,
    Object? floorColor = null,
  }) {
    return _then(_$RoomImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      gridWidth: null == gridWidth
          ? _value.gridWidth
          : gridWidth // ignore: cast_nullable_to_non_nullable
              as int,
      gridHeight: null == gridHeight
          ? _value.gridHeight
          : gridHeight // ignore: cast_nullable_to_non_nullable
              as int,
      placedItems: null == placedItems
          ? _value._placedItems
          : placedItems // ignore: cast_nullable_to_non_nullable
              as List<PlacedItem>,
      isUnlocked: null == isUnlocked
          ? _value.isUnlocked
          : isUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
      unlockCost: freezed == unlockCost
          ? _value.unlockCost
          : unlockCost // ignore: cast_nullable_to_non_nullable
              as int?,
      unlockAtTotalMinutes: freezed == unlockAtTotalMinutes
          ? _value.unlockAtTotalMinutes
          : unlockAtTotalMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      backgroundColor: null == backgroundColor
          ? _value.backgroundColor
          : backgroundColor // ignore: cast_nullable_to_non_nullable
              as String,
      floorColor: null == floorColor
          ? _value.floorColor
          : floorColor // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoomImpl implements _Room {
  const _$RoomImpl(
      {required this.id,
      required this.name,
      this.gridWidth = 8,
      this.gridHeight = 10,
      final List<PlacedItem> placedItems = const [],
      this.isUnlocked = true,
      this.unlockCost,
      this.unlockAtTotalMinutes,
      this.backgroundColor = '#E8F5E9',
      this.floorColor = '#A5D6A7'})
      : _placedItems = placedItems;

  factory _$RoomImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoomImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final int gridWidth;
  @override
  @JsonKey()
  final int gridHeight;
  final List<PlacedItem> _placedItems;
  @override
  @JsonKey()
  List<PlacedItem> get placedItems {
    if (_placedItems is EqualUnmodifiableListView) return _placedItems;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_placedItems);
  }

  @override
  @JsonKey()
  final bool isUnlocked;
  @override
  final int? unlockCost;
  @override
  final int? unlockAtTotalMinutes;
  @override
  @JsonKey()
  final String backgroundColor;
  @override
  @JsonKey()
  final String floorColor;

  @override
  String toString() {
    return 'Room(id: $id, name: $name, gridWidth: $gridWidth, gridHeight: $gridHeight, placedItems: $placedItems, isUnlocked: $isUnlocked, unlockCost: $unlockCost, unlockAtTotalMinutes: $unlockAtTotalMinutes, backgroundColor: $backgroundColor, floorColor: $floorColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoomImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.gridWidth, gridWidth) ||
                other.gridWidth == gridWidth) &&
            (identical(other.gridHeight, gridHeight) ||
                other.gridHeight == gridHeight) &&
            const DeepCollectionEquality()
                .equals(other._placedItems, _placedItems) &&
            (identical(other.isUnlocked, isUnlocked) ||
                other.isUnlocked == isUnlocked) &&
            (identical(other.unlockCost, unlockCost) ||
                other.unlockCost == unlockCost) &&
            (identical(other.unlockAtTotalMinutes, unlockAtTotalMinutes) ||
                other.unlockAtTotalMinutes == unlockAtTotalMinutes) &&
            (identical(other.backgroundColor, backgroundColor) ||
                other.backgroundColor == backgroundColor) &&
            (identical(other.floorColor, floorColor) ||
                other.floorColor == floorColor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      gridWidth,
      gridHeight,
      const DeepCollectionEquality().hash(_placedItems),
      isUnlocked,
      unlockCost,
      unlockAtTotalMinutes,
      backgroundColor,
      floorColor);

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoomImplCopyWith<_$RoomImpl> get copyWith =>
      __$$RoomImplCopyWithImpl<_$RoomImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoomImplToJson(
      this,
    );
  }
}

abstract class _Room implements Room {
  const factory _Room(
      {required final String id,
      required final String name,
      final int gridWidth,
      final int gridHeight,
      final List<PlacedItem> placedItems,
      final bool isUnlocked,
      final int? unlockCost,
      final int? unlockAtTotalMinutes,
      final String backgroundColor,
      final String floorColor}) = _$RoomImpl;

  factory _Room.fromJson(Map<String, dynamic> json) = _$RoomImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  int get gridWidth;
  @override
  int get gridHeight;
  @override
  List<PlacedItem> get placedItems;
  @override
  bool get isUnlocked;
  @override
  int? get unlockCost;
  @override
  int? get unlockAtTotalMinutes;
  @override
  String get backgroundColor;
  @override
  String get floorColor;

  /// Create a copy of Room
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoomImplCopyWith<_$RoomImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

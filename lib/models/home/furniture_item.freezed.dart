// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'furniture_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FurnitureItem _$FurnitureItemFromJson(Map<String, dynamic> json) {
  return _FurnitureItem.fromJson(json);
}

/// @nodoc
mixin _$FurnitureItem {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  FurnitureCategory get category => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  int get widthCells => throw _privateConstructorUsedError;
  int get heightCells => throw _privateConstructorUsedError;
  String? get assetPath => throw _privateConstructorUsedError;
  String? get emoji =>
      throw _privateConstructorUsedError; // For simple visual representation
  bool get isSpecial => throw _privateConstructorUsedError;
  String? get unlockRequirement => throw _privateConstructorUsedError;
  bool get isAvailable => throw _privateConstructorUsedError;

  /// Serializes this FurnitureItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FurnitureItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FurnitureItemCopyWith<FurnitureItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FurnitureItemCopyWith<$Res> {
  factory $FurnitureItemCopyWith(
          FurnitureItem value, $Res Function(FurnitureItem) then) =
      _$FurnitureItemCopyWithImpl<$Res, FurnitureItem>;
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      FurnitureCategory category,
      int price,
      int widthCells,
      int heightCells,
      String? assetPath,
      String? emoji,
      bool isSpecial,
      String? unlockRequirement,
      bool isAvailable});
}

/// @nodoc
class _$FurnitureItemCopyWithImpl<$Res, $Val extends FurnitureItem>
    implements $FurnitureItemCopyWith<$Res> {
  _$FurnitureItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FurnitureItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? price = null,
    Object? widthCells = null,
    Object? heightCells = null,
    Object? assetPath = freezed,
    Object? emoji = freezed,
    Object? isSpecial = null,
    Object? unlockRequirement = freezed,
    Object? isAvailable = null,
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
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as FurnitureCategory,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      widthCells: null == widthCells
          ? _value.widthCells
          : widthCells // ignore: cast_nullable_to_non_nullable
              as int,
      heightCells: null == heightCells
          ? _value.heightCells
          : heightCells // ignore: cast_nullable_to_non_nullable
              as int,
      assetPath: freezed == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String?,
      emoji: freezed == emoji
          ? _value.emoji
          : emoji // ignore: cast_nullable_to_non_nullable
              as String?,
      isSpecial: null == isSpecial
          ? _value.isSpecial
          : isSpecial // ignore: cast_nullable_to_non_nullable
              as bool,
      unlockRequirement: freezed == unlockRequirement
          ? _value.unlockRequirement
          : unlockRequirement // ignore: cast_nullable_to_non_nullable
              as String?,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FurnitureItemImplCopyWith<$Res>
    implements $FurnitureItemCopyWith<$Res> {
  factory _$$FurnitureItemImplCopyWith(
          _$FurnitureItemImpl value, $Res Function(_$FurnitureItemImpl) then) =
      __$$FurnitureItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String description,
      FurnitureCategory category,
      int price,
      int widthCells,
      int heightCells,
      String? assetPath,
      String? emoji,
      bool isSpecial,
      String? unlockRequirement,
      bool isAvailable});
}

/// @nodoc
class __$$FurnitureItemImplCopyWithImpl<$Res>
    extends _$FurnitureItemCopyWithImpl<$Res, _$FurnitureItemImpl>
    implements _$$FurnitureItemImplCopyWith<$Res> {
  __$$FurnitureItemImplCopyWithImpl(
      _$FurnitureItemImpl _value, $Res Function(_$FurnitureItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of FurnitureItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? price = null,
    Object? widthCells = null,
    Object? heightCells = null,
    Object? assetPath = freezed,
    Object? emoji = freezed,
    Object? isSpecial = null,
    Object? unlockRequirement = freezed,
    Object? isAvailable = null,
  }) {
    return _then(_$FurnitureItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as FurnitureCategory,
      price: null == price
          ? _value.price
          : price // ignore: cast_nullable_to_non_nullable
              as int,
      widthCells: null == widthCells
          ? _value.widthCells
          : widthCells // ignore: cast_nullable_to_non_nullable
              as int,
      heightCells: null == heightCells
          ? _value.heightCells
          : heightCells // ignore: cast_nullable_to_non_nullable
              as int,
      assetPath: freezed == assetPath
          ? _value.assetPath
          : assetPath // ignore: cast_nullable_to_non_nullable
              as String?,
      emoji: freezed == emoji
          ? _value.emoji
          : emoji // ignore: cast_nullable_to_non_nullable
              as String?,
      isSpecial: null == isSpecial
          ? _value.isSpecial
          : isSpecial // ignore: cast_nullable_to_non_nullable
              as bool,
      unlockRequirement: freezed == unlockRequirement
          ? _value.unlockRequirement
          : unlockRequirement // ignore: cast_nullable_to_non_nullable
              as String?,
      isAvailable: null == isAvailable
          ? _value.isAvailable
          : isAvailable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FurnitureItemImpl implements _FurnitureItem {
  const _$FurnitureItemImpl(
      {required this.id,
      required this.name,
      required this.description,
      required this.category,
      required this.price,
      required this.widthCells,
      required this.heightCells,
      this.assetPath,
      this.emoji,
      this.isSpecial = false,
      this.unlockRequirement,
      this.isAvailable = true});

  factory _$FurnitureItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$FurnitureItemImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String description;
  @override
  final FurnitureCategory category;
  @override
  final int price;
  @override
  final int widthCells;
  @override
  final int heightCells;
  @override
  final String? assetPath;
  @override
  final String? emoji;
// For simple visual representation
  @override
  @JsonKey()
  final bool isSpecial;
  @override
  final String? unlockRequirement;
  @override
  @JsonKey()
  final bool isAvailable;

  @override
  String toString() {
    return 'FurnitureItem(id: $id, name: $name, description: $description, category: $category, price: $price, widthCells: $widthCells, heightCells: $heightCells, assetPath: $assetPath, emoji: $emoji, isSpecial: $isSpecial, unlockRequirement: $unlockRequirement, isAvailable: $isAvailable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FurnitureItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.widthCells, widthCells) ||
                other.widthCells == widthCells) &&
            (identical(other.heightCells, heightCells) ||
                other.heightCells == heightCells) &&
            (identical(other.assetPath, assetPath) ||
                other.assetPath == assetPath) &&
            (identical(other.emoji, emoji) || other.emoji == emoji) &&
            (identical(other.isSpecial, isSpecial) ||
                other.isSpecial == isSpecial) &&
            (identical(other.unlockRequirement, unlockRequirement) ||
                other.unlockRequirement == unlockRequirement) &&
            (identical(other.isAvailable, isAvailable) ||
                other.isAvailable == isAvailable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      description,
      category,
      price,
      widthCells,
      heightCells,
      assetPath,
      emoji,
      isSpecial,
      unlockRequirement,
      isAvailable);

  /// Create a copy of FurnitureItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FurnitureItemImplCopyWith<_$FurnitureItemImpl> get copyWith =>
      __$$FurnitureItemImplCopyWithImpl<_$FurnitureItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FurnitureItemImplToJson(
      this,
    );
  }
}

abstract class _FurnitureItem implements FurnitureItem {
  const factory _FurnitureItem(
      {required final String id,
      required final String name,
      required final String description,
      required final FurnitureCategory category,
      required final int price,
      required final int widthCells,
      required final int heightCells,
      final String? assetPath,
      final String? emoji,
      final bool isSpecial,
      final String? unlockRequirement,
      final bool isAvailable}) = _$FurnitureItemImpl;

  factory _FurnitureItem.fromJson(Map<String, dynamic> json) =
      _$FurnitureItemImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  FurnitureCategory get category;
  @override
  int get price;
  @override
  int get widthCells;
  @override
  int get heightCells;
  @override
  String? get assetPath;
  @override
  String? get emoji; // For simple visual representation
  @override
  bool get isSpecial;
  @override
  String? get unlockRequirement;
  @override
  bool get isAvailable;

  /// Create a copy of FurnitureItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FurnitureItemImplCopyWith<_$FurnitureItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PlacedItem _$PlacedItemFromJson(Map<String, dynamic> json) {
  return _PlacedItem.fromJson(json);
}

/// @nodoc
mixin _$PlacedItem {
  String get instanceId => throw _privateConstructorUsedError;
  String get furnitureId => throw _privateConstructorUsedError;
  int get gridX => throw _privateConstructorUsedError;
  int get gridY => throw _privateConstructorUsedError;
  int get rotation => throw _privateConstructorUsedError; // 0, 90, 180, 270
  bool get isFlipped => throw _privateConstructorUsedError;

  /// Serializes this PlacedItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlacedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlacedItemCopyWith<PlacedItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlacedItemCopyWith<$Res> {
  factory $PlacedItemCopyWith(
          PlacedItem value, $Res Function(PlacedItem) then) =
      _$PlacedItemCopyWithImpl<$Res, PlacedItem>;
  @useResult
  $Res call(
      {String instanceId,
      String furnitureId,
      int gridX,
      int gridY,
      int rotation,
      bool isFlipped});
}

/// @nodoc
class _$PlacedItemCopyWithImpl<$Res, $Val extends PlacedItem>
    implements $PlacedItemCopyWith<$Res> {
  _$PlacedItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlacedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? instanceId = null,
    Object? furnitureId = null,
    Object? gridX = null,
    Object? gridY = null,
    Object? rotation = null,
    Object? isFlipped = null,
  }) {
    return _then(_value.copyWith(
      instanceId: null == instanceId
          ? _value.instanceId
          : instanceId // ignore: cast_nullable_to_non_nullable
              as String,
      furnitureId: null == furnitureId
          ? _value.furnitureId
          : furnitureId // ignore: cast_nullable_to_non_nullable
              as String,
      gridX: null == gridX
          ? _value.gridX
          : gridX // ignore: cast_nullable_to_non_nullable
              as int,
      gridY: null == gridY
          ? _value.gridY
          : gridY // ignore: cast_nullable_to_non_nullable
              as int,
      rotation: null == rotation
          ? _value.rotation
          : rotation // ignore: cast_nullable_to_non_nullable
              as int,
      isFlipped: null == isFlipped
          ? _value.isFlipped
          : isFlipped // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlacedItemImplCopyWith<$Res>
    implements $PlacedItemCopyWith<$Res> {
  factory _$$PlacedItemImplCopyWith(
          _$PlacedItemImpl value, $Res Function(_$PlacedItemImpl) then) =
      __$$PlacedItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String instanceId,
      String furnitureId,
      int gridX,
      int gridY,
      int rotation,
      bool isFlipped});
}

/// @nodoc
class __$$PlacedItemImplCopyWithImpl<$Res>
    extends _$PlacedItemCopyWithImpl<$Res, _$PlacedItemImpl>
    implements _$$PlacedItemImplCopyWith<$Res> {
  __$$PlacedItemImplCopyWithImpl(
      _$PlacedItemImpl _value, $Res Function(_$PlacedItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlacedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? instanceId = null,
    Object? furnitureId = null,
    Object? gridX = null,
    Object? gridY = null,
    Object? rotation = null,
    Object? isFlipped = null,
  }) {
    return _then(_$PlacedItemImpl(
      instanceId: null == instanceId
          ? _value.instanceId
          : instanceId // ignore: cast_nullable_to_non_nullable
              as String,
      furnitureId: null == furnitureId
          ? _value.furnitureId
          : furnitureId // ignore: cast_nullable_to_non_nullable
              as String,
      gridX: null == gridX
          ? _value.gridX
          : gridX // ignore: cast_nullable_to_non_nullable
              as int,
      gridY: null == gridY
          ? _value.gridY
          : gridY // ignore: cast_nullable_to_non_nullable
              as int,
      rotation: null == rotation
          ? _value.rotation
          : rotation // ignore: cast_nullable_to_non_nullable
              as int,
      isFlipped: null == isFlipped
          ? _value.isFlipped
          : isFlipped // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlacedItemImpl implements _PlacedItem {
  const _$PlacedItemImpl(
      {required this.instanceId,
      required this.furnitureId,
      required this.gridX,
      required this.gridY,
      this.rotation = 0,
      this.isFlipped = false});

  factory _$PlacedItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlacedItemImplFromJson(json);

  @override
  final String instanceId;
  @override
  final String furnitureId;
  @override
  final int gridX;
  @override
  final int gridY;
  @override
  @JsonKey()
  final int rotation;
// 0, 90, 180, 270
  @override
  @JsonKey()
  final bool isFlipped;

  @override
  String toString() {
    return 'PlacedItem(instanceId: $instanceId, furnitureId: $furnitureId, gridX: $gridX, gridY: $gridY, rotation: $rotation, isFlipped: $isFlipped)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlacedItemImpl &&
            (identical(other.instanceId, instanceId) ||
                other.instanceId == instanceId) &&
            (identical(other.furnitureId, furnitureId) ||
                other.furnitureId == furnitureId) &&
            (identical(other.gridX, gridX) || other.gridX == gridX) &&
            (identical(other.gridY, gridY) || other.gridY == gridY) &&
            (identical(other.rotation, rotation) ||
                other.rotation == rotation) &&
            (identical(other.isFlipped, isFlipped) ||
                other.isFlipped == isFlipped));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, instanceId, furnitureId, gridX, gridY, rotation, isFlipped);

  /// Create a copy of PlacedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlacedItemImplCopyWith<_$PlacedItemImpl> get copyWith =>
      __$$PlacedItemImplCopyWithImpl<_$PlacedItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlacedItemImplToJson(
      this,
    );
  }
}

abstract class _PlacedItem implements PlacedItem {
  const factory _PlacedItem(
      {required final String instanceId,
      required final String furnitureId,
      required final int gridX,
      required final int gridY,
      final int rotation,
      final bool isFlipped}) = _$PlacedItemImpl;

  factory _PlacedItem.fromJson(Map<String, dynamic> json) =
      _$PlacedItemImpl.fromJson;

  @override
  String get instanceId;
  @override
  String get furnitureId;
  @override
  int get gridX;
  @override
  int get gridY;
  @override
  int get rotation; // 0, 90, 180, 270
  @override
  bool get isFlipped;

  /// Create a copy of PlacedItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlacedItemImplCopyWith<_$PlacedItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

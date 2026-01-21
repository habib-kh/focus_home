import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    String? email,
    String? displayName,
    @Default(0) int coins,
    @Default(0) int totalFocusMinutes,
    @Default(0) int currentStreak,
    @Default(0) int longestStreak,
    DateTime? lastFocusDate,
    @Default([]) List<String> ownedFurnitureIds,
    @Default(['room_1']) List<String> unlockedRoomIds,
    @Default([]) List<String> unlockedAchievements,
    required DateTime createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.newUser(String id) => UserModel(
        id: id,
        createdAt: DateTime.now(),
      );
}

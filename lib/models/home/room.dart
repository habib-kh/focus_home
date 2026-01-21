import 'package:freezed_annotation/freezed_annotation.dart';
import 'furniture_item.dart';

part 'room.freezed.dart';
part 'room.g.dart';

@freezed
class Room with _$Room {
  const factory Room({
    required String id,
    required String name,
    @Default(8) int gridWidth,
    @Default(10) int gridHeight,
    @Default([]) List<PlacedItem> placedItems,
    @Default(true) bool isUnlocked,
    int? unlockCost,
    int? unlockAtTotalMinutes,
    @Default('#E8F5E9') String backgroundColor,
    @Default('#A5D6A7') String floorColor,
  }) = _Room;

  factory Room.fromJson(Map<String, dynamic> json) => _$RoomFromJson(json);
}

// Default rooms available in the app
class DefaultRooms {
  static List<Room> get all => [
        const Room(
          id: 'room_1',
          name: 'Living Room',
          isUnlocked: true,
          backgroundColor: '#E8F5E9',
          floorColor: '#A5D6A7',
        ),
        const Room(
          id: 'room_2',
          name: 'Bedroom',
          isUnlocked: false,
          unlockCost: 500,
          backgroundColor: '#E3F2FD',
          floorColor: '#90CAF9',
        ),
        const Room(
          id: 'room_3',
          name: 'Study',
          isUnlocked: false,
          unlockAtTotalMinutes: 300, // 5 hours
          backgroundColor: '#FFF3E0',
          floorColor: '#FFCC80',
        ),
        const Room(
          id: 'room_4',
          name: 'Garden',
          isUnlocked: false,
          unlockCost: 1000,
          backgroundColor: '#E8F5E9',
          floorColor: '#81C784',
        ),
      ];
}

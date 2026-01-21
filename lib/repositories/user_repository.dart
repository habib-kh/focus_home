import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user/user_model.dart';
import '../models/timer/focus_session.dart';
import '../models/home/room.dart';

class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collection references
  CollectionReference<Map<String, dynamic>> get _usersCollection =>
      _firestore.collection('users');

  DocumentReference<Map<String, dynamic>> _userDoc(String uid) =>
      _usersCollection.doc(uid);

  CollectionReference<Map<String, dynamic>> _sessionsCollection(String uid) =>
      _userDoc(uid).collection('sessions');

  CollectionReference<Map<String, dynamic>> _roomsCollection(String uid) =>
      _userDoc(uid).collection('rooms');

  // Create or update user
  Future<void> saveUser(UserModel user) async {
    await _userDoc(user.id).set(user.toJson(), SetOptions(merge: true));
  }

  // Get user by ID
  Future<UserModel?> getUser(String uid) async {
    final doc = await _userDoc(uid).get();
    if (!doc.exists || doc.data() == null) {
      return null;
    }
    return UserModel.fromJson(doc.data()!);
  }

  // Stream user changes
  Stream<UserModel?> watchUser(String uid) {
    return _userDoc(uid).snapshots().map((doc) {
      if (!doc.exists || doc.data() == null) {
        return null;
      }
      return UserModel.fromJson(doc.data()!);
    });
  }

  // Save focus session
  Future<void> saveSession(String uid, FocusSession session) async {
    await _sessionsCollection(uid).doc(session.id).set(session.toJson());
  }

  // Get all sessions
  Future<List<FocusSession>> getSessions(String uid) async {
    final snapshot = await _sessionsCollection(uid)
        .orderBy('startTime', descending: true)
        .limit(100)
        .get();

    return snapshot.docs
        .map((doc) => FocusSession.fromJson(doc.data()))
        .toList();
  }

  // Save room layout
  Future<void> saveRoom(String uid, Room room) async {
    await _roomsCollection(uid).doc(room.id).set(room.toJson());
  }

  // Get all rooms
  Future<List<Room>> getRooms(String uid) async {
    final snapshot = await _roomsCollection(uid).get();
    return snapshot.docs.map((doc) => Room.fromJson(doc.data())).toList();
  }

  // Stream rooms
  Stream<List<Room>> watchRooms(String uid) {
    return _roomsCollection(uid).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Room.fromJson(doc.data())).toList();
    });
  }

  // Update specific user fields
  Future<void> updateUserFields(String uid, Map<String, dynamic> fields) async {
    await _userDoc(uid).update(fields);
  }

  // Add coins (with server timestamp for validation)
  Future<void> addCoins(String uid, int amount) async {
    await _userDoc(uid).update({
      'coins': FieldValue.increment(amount),
      'lastUpdated': FieldValue.serverTimestamp(),
    });
  }

  // Add focus minutes
  Future<void> addFocusMinutes(String uid, int minutes) async {
    await _userDoc(uid).update({
      'totalFocusMinutes': FieldValue.increment(minutes),
      'lastUpdated': FieldValue.serverTimestamp(),
    });
  }

  // Add furniture to owned list
  Future<void> addFurniture(String uid, String furnitureId) async {
    await _userDoc(uid).update({
      'ownedFurnitureIds': FieldValue.arrayUnion([furnitureId]),
    });
  }

  // Unlock room
  Future<void> unlockRoom(String uid, String roomId) async {
    await _userDoc(uid).update({
      'unlockedRoomIds': FieldValue.arrayUnion([roomId]),
    });
  }

  // Add achievement
  Future<void> addAchievement(String uid, String achievementId) async {
    await _userDoc(uid).update({
      'unlockedAchievements': FieldValue.arrayUnion([achievementId]),
    });
  }

  // Delete user data
  Future<void> deleteUserData(String uid) async {
    // Delete subcollections first
    final sessions = await _sessionsCollection(uid).get();
    for (final doc in sessions.docs) {
      await doc.reference.delete();
    }

    final rooms = await _roomsCollection(uid).get();
    for (final doc in rooms.docs) {
      await doc.reference.delete();
    }

    // Delete user document
    await _userDoc(uid).delete();
  }
}

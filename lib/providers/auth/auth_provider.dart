import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/auth_service.dart';
import '../../repositories/user_repository.dart';
import '../../models/user/user_model.dart';

// Auth service provider
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// User repository provider
final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

// Auth state provider
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges;
});

// Auth state notifier for actions
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final AuthService _authService;
  final UserRepository _userRepository;

  AuthNotifier(this._authService, this._userRepository)
      : super(const AsyncValue.loading()) {
    _init();
  }

  void _init() {
    _authService.authStateChanges.listen((user) {
      state = AsyncValue.data(user);
    });
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      await _authService.signInWithEmail(email, password);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> registerWithEmail(String email, String password, String displayName) async {
    state = const AsyncValue.loading();
    try {
      final credential = await _authService.registerWithEmail(email, password);
      final user = credential.user;

      if (user != null) {
        // Update display name
        await _authService.updateDisplayName(displayName);

        // Create user in Firestore
        final newUser = UserModel(
          id: user.uid,
          email: user.email ?? email,
          displayName: displayName,
          coins: 0,
          totalFocusMinutes: 0,
          currentStreak: 0,
          longestStreak: 0,
          lastFocusDate: null,
          ownedFurnitureIds: [],
          unlockedRoomIds: ['living_room'], // Start with living room unlocked
          unlockedAchievements: [],
          createdAt: DateTime.now(),
        );

        await _userRepository.saveUser(newUser);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final credential = await _authService.signInWithGoogle();

      if (credential?.user != null) {
        final user = credential!.user!;

        // Check if user exists in Firestore
        final existingUser = await _userRepository.getUser(user.uid);

        if (existingUser == null) {
          // Create new user
          final newUser = UserModel(
            id: user.uid,
            email: user.email ?? '',
            displayName: user.displayName ?? 'Focus Champion',
            coins: 0,
            totalFocusMinutes: 0,
            currentStreak: 0,
            longestStreak: 0,
            lastFocusDate: null,
            ownedFurnitureIds: [],
            unlockedRoomIds: ['living_room'],
            unlockedAchievements: [],
            createdAt: DateTime.now(),
          );

          await _userRepository.saveUser(newUser);
        }
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<void> resetPassword(String email) async {
    await _authService.resetPassword(email);
  }
}

final authNotifierProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  return AuthNotifier(
    ref.watch(authServiceProvider),
    ref.watch(userRepositoryProvider),
  );
});

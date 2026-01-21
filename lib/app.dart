import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding/onboarding_screen.dart';

// Provider to check if onboarding is complete
final onboardingCompleteProvider = FutureProvider<bool>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool('onboarding_complete') ?? false;
});

class FocusHomeApp extends ConsumerWidget {
  const FocusHomeApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onboardingComplete = ref.watch(onboardingCompleteProvider);

    return MaterialApp(
      title: 'FocusHome',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: onboardingComplete.when(
        data: (complete) {
          if (!complete) {
            return const OnboardingScreen();
          }
          return const MainShell();
        },
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => const OnboardingScreen(),
      ),
    );
  }
}

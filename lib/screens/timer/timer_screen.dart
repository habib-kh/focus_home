import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../providers/timer/timer_provider.dart';
import '../../providers/timer/timer_state.dart';
import '../../providers/user/user_provider.dart';
import '../../providers/achievements/achievement_provider.dart';
import '../../widgets/common/coin_display.dart';
import '../../widgets/timer/circular_timer.dart';
import '../../widgets/timer/duration_picker.dart';
import '../../widgets/common/achievement_celebration.dart';
import '../../widgets/common/confetti_animation.dart';
import '../home_editor/home_screen.dart';
import '../shop/shop_screen.dart';
import '../profile/profile_screen.dart';

// Provider for streak bonus calculation
final streakBonusProvider = Provider<double>((ref) {
  final streak = ref.watch(userStreakProvider);
  if (streak >= 7) return 1.5; // 50% bonus for 7+ day streak
  if (streak >= 3) return 1.25; // 25% bonus for 3+ day streak
  return 1.0;
});

final earnableCoinsWithBonusProvider = Provider<int>((ref) {
  final baseCoins = ref.watch(earnableCoinsProvider);
  final bonus = ref.watch(streakBonusProvider);
  return (baseCoins * bonus).round();
});

class TimerScreen extends ConsumerWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final selectedDuration = ref.watch(selectedDurationProvider);
    final earnableCoins = ref.watch(earnableCoinsWithBonusProvider);
    final userCoins = ref.watch(userCoinsProvider);
    final userStreak = ref.watch(userStreakProvider);
    final streakBonus = ref.watch(streakBonusProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Focus'),
        actions: [
          CoinDisplay(coins: userCoins),
          const SizedBox(width: 16),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: timerState.isIdle
                ? _IdleView(
                    selectedDuration: selectedDuration,
                    earnableCoins: earnableCoins,
                    streak: userStreak,
                    streakBonus: streakBonus,
                    onDurationChanged: (duration) {
                      ref.read(selectedDurationProvider.notifier).state =
                          duration;
                    },
                    onStart: () {
                      ref
                          .read(timerProvider.notifier)
                          .startSession(selectedDuration);
                    },
                  )
                : timerState.isRunning
                    ? _RunningView(
                        timerState: timerState,
                        onCancel: () => _showCancelDialog(context, ref),
                      )
                    : _CompletedView(
                        timerState: timerState,
                        streakBonus: streakBonus,
                        onReset: () {
                          if (timerState.isCompleted) {
                            final sessionMinutes = timerState.totalSeconds ~/ 60;
                            final bonus = ref.read(streakBonusProvider);
                            final totalCoins =
                                (sessionMinutes * AppConstants.coinsPerMinute * bonus)
                                    .round();

                            // Add coins and focus time to user
                            ref.read(userProvider.notifier).addCoins(totalCoins);
                            ref
                                .read(userProvider.notifier)
                                .addFocusMinutes(sessionMinutes);

                            // Check for achievements
                            final checker = ref.read(achievementCheckerProvider);
                            checker.checkSingleSessionAchievement(sessionMinutes);
                            final newAchievements = checker.checkAndUnlock();

                            // Show celebration for first achievement
                            if (newAchievements.isNotEmpty && context.mounted) {
                              showAchievementCelebration(
                                  context, newAchievements.first);
                            }
                          }
                          ref.read(timerProvider.notifier).reset();
                        },
                      ),
          ),
          // Achievement banner overlay
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AchievementCelebration(),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Give Up?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Are you sure you want to end this session?'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning, color: AppColors.error),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'You will earn 0 coins for this session',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.error,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep Focusing'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(timerProvider.notifier).cancelSession();
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Give Up'),
          ),
        ],
      ),
    );
  }
}

class _IdleView extends StatelessWidget {
  final int selectedDuration;
  final int earnableCoins;
  final int streak;
  final double streakBonus;
  final ValueChanged<int> onDurationChanged;
  final VoidCallback onStart;

  const _IdleView({
    required this.selectedDuration,
    required this.earnableCoins,
    required this.streak,
    required this.streakBonus,
    required this.onDurationChanged,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final hasBonus = streakBonus > 1.0;
    final bonusPercent = ((streakBonus - 1) * 100).round();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Timer preview
          CircularTimer(
            remainingTime: Duration(minutes: selectedDuration),
            totalTime: Duration(minutes: selectedDuration),
          ),
          const SizedBox(height: 32),
          // Duration picker
          DurationPicker(
            selectedMinutes: selectedDuration,
            onDurationSelected: onDurationChanged,
          ),
          const SizedBox(height: 24),
          // Earnable coins with streak bonus
          _EarnableCoinsWithBonus(
            coins: earnableCoins,
            hasBonus: hasBonus,
            bonusPercent: bonusPercent,
          ),
          const SizedBox(height: 32),
          // Start button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: onStart,
              child: const Text(
                'START FOCUS',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Streak info
          if (streak > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: hasBonus
                    ? Border.all(color: AppColors.secondary.withOpacity(0.5))
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.local_fire_department,
                    color: AppColors.secondary,
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$streak day streak!',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (hasBonus)
                        Text(
                          '+$bonusPercent% coin bonus active',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.coin,
                                  ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _EarnableCoinsWithBonus extends StatelessWidget {
  final int coins;
  final bool hasBonus;
  final int bonusPercent;

  const _EarnableCoinsWithBonus({
    required this.coins,
    required this.hasBonus,
    required this.bonusPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.success.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.stars,
            color: AppColors.success,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Earn ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          Text(
            '$coins',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.coin,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.monetization_on,
            color: AppColors.coin,
            size: 18,
          ),
          if (hasBonus) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '+$bonusPercent%',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RunningView extends StatelessWidget {
  final TimerState timerState;
  final VoidCallback onCancel;

  const _RunningView({
    required this.timerState,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Spacer(),
          CircularTimer(
            remainingTime: timerState.remainingDuration,
            totalTime: timerState.totalDuration,
            isRunning: true,
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.warning.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.warning_amber,
                  color: AppColors.warning,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Leaving the app will end your session with 0 coins!',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.warning,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: onCancel,
            icon: const Icon(Icons.close, color: AppColors.error),
            label: Text(
              'Give Up (0 coins)',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _CompletedView extends StatefulWidget {
  final TimerState timerState;
  final double streakBonus;
  final VoidCallback onReset;

  const _CompletedView({
    required this.timerState,
    required this.streakBonus,
    required this.onReset,
  });

  @override
  State<_CompletedView> createState() => _CompletedViewState();
}

class _CompletedViewState extends State<_CompletedView> {
  bool _showConfetti = false;

  @override
  void initState() {
    super.initState();
    if (widget.timerState.isCompleted) {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _showConfetti = true;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isSuccess = widget.timerState.isCompleted;
    final bonusPercent = ((widget.streakBonus - 1) * 100).round();
    final hasBonus = widget.streakBonus > 1.0;
    final totalCoins = (widget.timerState.earnableCoins * widget.streakBonus).round();

    return ConfettiAnimation(
      isPlaying: _showConfetti && isSuccess,
      child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Spacer(),
          Icon(
            isSuccess ? Icons.celebration : Icons.sentiment_dissatisfied,
            size: 80,
            color: isSuccess ? AppColors.success : AppColors.error,
          ),
          const SizedBox(height: 24),
          Text(
            isSuccess ? 'Great Job!' : 'Session Failed',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: isSuccess ? AppColors.success : AppColors.error,
                ),
          ),
          const SizedBox(height: 16),
          if (isSuccess) ...[
            Text(
              'You earned',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            CoinDisplay(coins: totalCoins, large: true),
            if (hasBonus) ...[
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Includes +$bonusPercent% streak bonus!',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.secondary,
                      ),
                ),
              ),
            ],
          ] else ...[
            Text(
              widget.timerState.failureReason ?? 'Session was interrupted',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'No coins earned',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.error,
                  ),
            ),
          ],
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: widget.onReset,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isSuccess ? AppColors.primary : AppColors.textSecondary,
              ),
              child: Text(
                isSuccess ? 'Continue' : 'Try Again',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
      ),
    );
  }
}

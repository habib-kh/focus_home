import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/extensions.dart';

class CircularTimer extends StatelessWidget {
  final Duration remainingTime;
  final Duration totalTime;
  final bool isRunning;
  final bool isFailed;
  final bool isCompleted;

  const CircularTimer({
    super.key,
    required this.remainingTime,
    required this.totalTime,
    this.isRunning = false,
    this.isFailed = false,
    this.isCompleted = false,
  });

  double get progress {
    if (totalTime.inSeconds == 0) return 0;
    return 1.0 - (remainingTime.inSeconds / totalTime.inSeconds);
  }

  Color get progressColor {
    if (isFailed) return AppColors.timerFailed;
    if (isCompleted) return AppColors.success;
    return AppColors.timerActive;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          CustomPaint(
            size: const Size(280, 280),
            painter: _TimerPainter(
              progress: progress,
              progressColor: progressColor,
              backgroundColor: AppColors.timerBackground,
              strokeWidth: 12,
            ),
          ),
          // Time display
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                remainingTime.toTimerString(),
                style: AppTypography.timerDisplay.copyWith(
                  color: progressColor,
                ),
              ),
              if (isRunning) ...[
                const SizedBox(height: 8),
                Text(
                  'Stay focused!',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
              if (isFailed) ...[
                const SizedBox(height: 8),
                Text(
                  'Session failed',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.error,
                      ),
                ),
              ],
              if (isCompleted) ...[
                const SizedBox(height: 8),
                Text(
                  'Complete!',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TimerPainter extends CustomPainter {
  final double progress;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  _TimerPainter({
    required this.progress,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_TimerPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor;
  }
}

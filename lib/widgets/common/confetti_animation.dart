import 'dart:math';
import 'package:flutter/material.dart';

class ConfettiAnimation extends StatefulWidget {
  final Widget child;
  final bool isPlaying;

  const ConfettiAnimation({
    super.key,
    required this.child,
    this.isPlaying = false,
  });

  @override
  State<ConfettiAnimation> createState() => _ConfettiAnimationState();
}

class _ConfettiAnimationState extends State<ConfettiAnimation>
    with TickerProviderStateMixin {
  late List<_Confetti> _confetti;
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _confetti = List.generate(50, (index) => _Confetti());
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    if (widget.isPlaying) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(ConfettiAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _confetti = List.generate(50, (index) => _Confetti());
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.isPlaying)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: _ConfettiPainter(
                      confetti: _confetti,
                      progress: _controller.value,
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _Confetti {
  final double x;
  final double delay;
  final double speed;
  final double rotation;
  final Color color;
  final double size;

  _Confetti()
      : x = Random().nextDouble(),
        delay = Random().nextDouble() * 0.3,
        speed = 0.5 + Random().nextDouble() * 0.5,
        rotation = Random().nextDouble() * 360,
        color = _randomColor(),
        size = 8 + Random().nextDouble() * 8;

  static Color _randomColor() {
    const colors = [
      Color(0xFF4CAF50),
      Color(0xFFFFD700),
      Color(0xFFFF6B6B),
      Color(0xFF64B5F6),
      Color(0xFFBA68C8),
      Color(0xFFFFB74D),
    ];
    return colors[Random().nextInt(colors.length)];
  }
}

class _ConfettiPainter extends CustomPainter {
  final List<_Confetti> confetti;
  final double progress;

  _ConfettiPainter({required this.confetti, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final c in confetti) {
      final adjustedProgress = (progress - c.delay).clamp(0.0, 1.0) * c.speed;
      if (adjustedProgress <= 0) continue;

      final x = c.x * size.width;
      final y = adjustedProgress * size.height * 1.2;
      final opacity = (1 - adjustedProgress).clamp(0.0, 1.0);

      final paint = Paint()
        ..color = c.color.withOpacity(opacity)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(c.rotation + adjustedProgress * 5);

      // Draw confetti shape (rectangle or circle randomly)
      if (c.size > 12) {
        canvas.drawRect(
          Rect.fromCenter(center: Offset.zero, width: c.size, height: c.size / 2),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, c.size / 2, paint);
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';

class TickAnimationSuccess extends StatefulWidget {
  final Color color;
  const TickAnimationSuccess({super.key,required this.color});

  @override
  State<TickAnimationSuccess> createState() => _TickAnimationSuccessState();
}

class _TickAnimationSuccessState extends State<TickAnimationSuccess>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _tickAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _tickAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _tickAnimation,
      builder: (context, child) {
        return CustomPaint(
          painter: TickPainter(progress: _tickAnimation.value, color: widget.color),
          child: Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.color.withOpacity(0.3),
            ),
          ),
        );
      },
    );
  }
}

class TickPainter extends CustomPainter {
  final double progress;
  final Color color;

  TickPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Path path = Path();
    path.moveTo(size.width * 0.3, size.height * 0.55);
    path.lineTo(size.width * 0.45, size.height * 0.7);
    path.lineTo(size.width * 0.75, size.height * 0.4);

    final PathMetrics pm = path.computeMetrics();
    for (final metric in pm) {
      final extractPath = metric.extractPath(0.0, metric.length * progress);
      canvas.drawPath(extractPath, paint);
    }
  }

  @override
  bool shouldRepaint(covariant TickPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

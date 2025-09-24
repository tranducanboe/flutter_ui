import 'dart:math' as math;
import 'package:flutter/material.dart';

class GradientCircularPercent extends StatelessWidget {
  final double percent; // 0.0 -> 1.0
  final double size;
  final double strokeWidth;
  final List<Color> colors;
  final Color backgroundColor;
  final TextStyle? centerTextStyle;
  final bool showCenterPercent;

  const GradientCircularPercent({
    super.key,
    required this.percent,
    this.size = 160,
    this.strokeWidth = 12,
    this.colors = const [Color(0xFFD064EB), Color(0xFFFDB55D)],
    this.backgroundColor = const Color(0x22FFFFFF),
    this.centerTextStyle,
    this.showCenterPercent = true,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = percent.clamp(0.0, 1.0);

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _GradientCircularPainter(
          percent: clamped,
          strokeWidth: strokeWidth,
          colors: colors,
          backgroundColor: backgroundColor,
        ),
        child: Center(
          child: showCenterPercent
              ? Text(
            '${(clamped * 100).round()}%',
            style: centerTextStyle ??
                const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
          )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class _GradientCircularPainter extends CustomPainter {
  final double percent; // 0.0 -> 1.0
  final double strokeWidth;
  final List<Color> colors;
  final Color backgroundColor;

  _GradientCircularPainter({
    required this.percent,
    required this.strokeWidth,
    required this.colors,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    // Background circle
    final bgPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = backgroundColor;
    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc with gradient
    final rect = Rect.fromCircle(center: center, radius: radius);
    final startAngle = -math.pi / 2; // start at top
    final sweep = (2 * math.pi) * percent.clamp(0.0, 1.0);

    final gradient = SweepGradient(
      startAngle: 0.0,
      endAngle: 2 * math.pi,
      colors: colors,
    );

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = gradient.createShader(rect);


    canvas.drawArc(rect, startAngle, sweep, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant _GradientCircularPainter oldDelegate) {
    return oldDelegate.percent != percent ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.colors != colors ||
        oldDelegate.backgroundColor != backgroundColor;
  }
}
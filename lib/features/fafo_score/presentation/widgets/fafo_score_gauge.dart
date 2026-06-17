import 'dart:math';
import 'package:flutter/material.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';

class FafoScoreGauge extends StatefulWidget {
  final int score;
  final String label;
  final String description;

  const FafoScoreGauge({
    super.key,
    required this.score,
    required this.label,
    required this.description,
  });

  @override
  State<FafoScoreGauge> createState() => _FafoScoreGaugeState();
}

class _FafoScoreGaugeState extends State<FafoScoreGauge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _animation = Tween<double>(begin: 0, end: widget.score / 100).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(FafoScoreGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.score != widget.score) {
      _animation = Tween<double>(begin: _animation.value, end: widget.score / 100).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _gaugeColor(int score) {
    if (score <= 40) return AppColors.success;
    if (score <= 60) return AppColors.secondary;
    return AppColors.danger;
  }

  @override
  Widget build(BuildContext context) {
    final color = _gaugeColor(widget.score);
    return Column(
      children: [
        SizedBox(
          width: 200,
          height: 200,
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, _) => CustomPaint(
              painter: _GaugePainter(progress: _animation.value, color: color),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.score.toString(),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(color: color),
                    ),
                    Text('FAFO', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.muted)),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(widget.label, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: color)),
        const SizedBox(height: 4),
        Text(widget.description, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            textAlign: TextAlign.center),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double progress; // 0.0–1.0
  final Color color;

  const _GaugePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 10;
    const startAngle = pi * 0.75;
    const sweepTotal = pi * 1.5;

    // Background arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepTotal,
      false,
      Paint()
        ..color = Colors.grey.withAlpha(51)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 16
        ..strokeCap = StrokeCap.round,
    );

    // Foreground arc
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepTotal * progress,
        false,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 16
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}

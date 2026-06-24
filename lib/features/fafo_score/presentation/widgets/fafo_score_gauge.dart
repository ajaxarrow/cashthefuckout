import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _animation = Tween<double>(begin: 0, end: widget.score / 100).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(FafoScoreGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.score != widget.score) {
      _animation = Tween<double>(
              begin: _animation.value, end: widget.score / 100)
          .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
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
    final t = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 3),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'FAFO SCORE',
                style: t.labelSmall?.copyWith(
                  color: AppColors.muted,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                  fontSize: 10,
                ),
              ),
              Text(
                '${widget.score}/100',
                style: GoogleFonts.spaceGrotesk(
                  color: color,
                  fontWeight: FontWeight.w900,
                  fontSize: 36,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Brutalist bar track
          Container(
            height: 20,
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 2),
            ),
            child: AnimatedBuilder(
              animation: _animation,
              builder: (_, __) => Row(
                children: [
                  Flexible(
                    flex: (_animation.value * 100).round(),
                    child: Container(color: color),
                  ),
                  Flexible(
                    flex: 100 - (_animation.value * 100).round(),
                    child: const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Level label
          Container(
            color: color,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Text(
              widget.label.toUpperCase(),
              style: t.labelMedium?.copyWith(
                color: AppColors.dark,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.description,
            style: t.bodySmall?.copyWith(color: AppColors.muted, height: 1.4),
          ),
        ],
      ),
    );
  }
}

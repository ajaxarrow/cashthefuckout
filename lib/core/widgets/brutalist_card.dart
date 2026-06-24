import 'package:flutter/material.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';

class BrutalistCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? accentColor;
  final double borderWidth;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const BrutalistCard({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderColor,
    this.accentColor,
    this.borderWidth = 2.5,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = backgroundColor ?? scheme.surface;
    final border = borderColor ?? scheme.outline;

    Widget content = accentColor != null
        ? IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 6, color: accentColor),
                Expanded(child: Padding(padding: padding, child: child)),
              ],
            ),
          )
        : Padding(padding: padding, child: child);

    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: BoxDecoration(
          color: bg,
          border: Border.all(color: border, width: borderWidth),
        ),
        child: content,
      ),
    );
  }
}

class BrutalistStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final Color? accentColor;
  final VoidCallback? onTap;

  const BrutalistStatCard(
    this.label,
    this.value, {
    super.key,
    required this.valueColor,
    this.accentColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      child: BrutalistCard(
      accentColor: accentColor,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: t.labelLarge?.copyWith(
              color: AppColors.muted,
              fontSize: 10,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: t.titleLarge?.copyWith(
              color: valueColor,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    ));
  }
}

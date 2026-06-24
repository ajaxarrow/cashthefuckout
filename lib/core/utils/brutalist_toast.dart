import 'package:flutter/material.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';

void showBrutalistToast(
  BuildContext context,
  String message, {
  Color? accentColor,
  Duration duration = const Duration(seconds: 2),
}) {
  final color = accentColor ?? AppColors.secondary;
  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        duration: duration,
        content: Container(
          decoration: BoxDecoration(
            color: AppColors.dark,
            border: Border(
              left: BorderSide(color: color, width: 4),
              top: BorderSide(color: AppColors.border, width: 1),
              right: BorderSide(color: AppColors.border, width: 1),
              bottom: BorderSide(color: AppColors.border, width: 1),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Text(
            message,
            style: TextStyle(
              color: color == AppColors.danger ? AppColors.danger : Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              fontSize: 12,
              fontFamily: 'Courier New',
            ),
          ),
        ),
      ),
    );
}

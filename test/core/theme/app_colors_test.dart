import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';

void main() {
  test('primary is the correct red', () => expect(AppColors.primary, const Color(0xFFFF3B30)));
  test('all core colors are fully opaque', () {
    for (final c in [AppColors.primary, AppColors.secondary, AppColors.dark]) {
      expect((c.a * 255.0).round().clamp(0, 255), 255);
    }
  });
}

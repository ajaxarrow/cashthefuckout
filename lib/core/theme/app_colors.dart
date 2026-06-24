import 'package:flutter/material.dart';
import 'color_preset.dart';

class AppColors {
  // ── Preset-controlled (updated at runtime via updateFromPreset) ───────────────
  // Default values match ORIGINAL CRIMINAL preset (light mode)
  static Color primary       = const Color(0xFFFF3B30);
  static Color secondary     = const Color(0xFFFFD60A);
  static Color secondaryDark = const Color(0xFFD4900A);
  static Color accent        = const Color(0xFF00E5FF);
  static Color background    = const Color(0xFFF0F0F0);
  static Color surface       = const Color(0xFFFFFFFF);
  static Color border        = const Color(0xFF111111);

  // ── Structural constants (never change with presets) ─────────────────────────
  static const Color dark    = Color(0xFF111111);
  static const Color muted   = Color(0xFF888888);
  static const Color danger  = Color(0xFFFF1A1A);
  static const Color success = Color(0xFF00C853);
  static const Color warning = Color(0xFFFF9500);

  static void updateFromPreset(ColorPreset preset, Brightness brightness) {
    if (brightness == Brightness.dark) {
      primary    = preset.darkPrimary;
      secondary  = preset.darkSecondary;
      accent     = preset.darkAccent;
      background = preset.darkScaffold ?? const Color(0xFF0D0D0D);
      surface    = preset.darkSurface  ?? const Color(0xFF1C1C1C);
      border     = const Color(0xFF2E2E2E);
    } else {
      primary    = preset.lightPrimary;
      secondary  = preset.lightSecondary;
      accent     = preset.lightAccent;
      background = preset.lightScaffold ?? const Color(0xFFF0F0F0);
      surface    = preset.lightSurface  ?? const Color(0xFFFFFFFF);
      border     = const Color(0xFF111111);
    }
    final hsl = HSLColor.fromColor(secondary);
    secondaryDark = hsl.lightness < 0.4
        ? secondary
        : hsl.withLightness((hsl.lightness * 0.72).clamp(0.0, 1.0)).toColor();
  }
}

import 'package:flutter/material.dart';

// Theme extension so widgets can gradually migrate from AppColors to dynamic colors.
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  final Color primary;
  final Color secondary;
  final Color accent;

  const AppColorExtension({
    required this.primary,
    required this.secondary,
    required this.accent,
  });

  @override
  AppColorExtension copyWith({Color? primary, Color? secondary, Color? accent}) =>
      AppColorExtension(
        primary: primary ?? this.primary,
        secondary: secondary ?? this.secondary,
        accent: accent ?? this.accent,
      );

  @override
  AppColorExtension lerp(AppColorExtension? other, double t) {
    if (other == null) return this;
    return AppColorExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }
}

class ColorPreset {
  final String id;
  final String name;
  final bool isBuiltIn;

  final Color lightPrimary;
  final Color lightSecondary;
  final Color lightAccent;
  final Color? lightScaffold;
  final Color? lightSurface;

  final Color darkPrimary;
  final Color darkSecondary;
  final Color darkAccent;
  final Color? darkScaffold;
  final Color? darkSurface;

  const ColorPreset({
    required this.id,
    required this.name,
    this.isBuiltIn = false,
    required this.lightPrimary,
    required this.lightSecondary,
    required this.lightAccent,
    this.lightScaffold,
    this.lightSurface,
    required this.darkPrimary,
    required this.darkSecondary,
    required this.darkAccent,
    this.darkScaffold,
    this.darkSurface,
  });

  // Computes a darker version of secondary for readability on light backgrounds.
  Color get lightSecondaryReadable {
    final hsl = HSLColor.fromColor(lightSecondary);
    if (hsl.lightness < 0.45) return lightSecondary;
    return hsl.withLightness((hsl.lightness * 0.62).clamp(0.0, 1.0)).toColor();
  }

  Color get darkSecondaryReadable {
    final hsl = HSLColor.fromColor(darkSecondary);
    if (hsl.lightness < 0.45) return darkSecondary;
    return hsl.withLightness((hsl.lightness * 0.72).clamp(0.0, 1.0)).toColor();
  }

  ColorPreset copyWith({
    String? id,
    String? name,
    bool? isBuiltIn,
    Color? lightPrimary,
    Color? lightSecondary,
    Color? lightAccent,
    Color? lightScaffold,
    Color? lightSurface,
    Color? darkPrimary,
    Color? darkSecondary,
    Color? darkAccent,
    Color? darkScaffold,
    Color? darkSurface,
  }) =>
      ColorPreset(
        id: id ?? this.id,
        name: name ?? this.name,
        isBuiltIn: isBuiltIn ?? this.isBuiltIn,
        lightPrimary: lightPrimary ?? this.lightPrimary,
        lightSecondary: lightSecondary ?? this.lightSecondary,
        lightAccent: lightAccent ?? this.lightAccent,
        lightScaffold: lightScaffold ?? this.lightScaffold,
        lightSurface: lightSurface ?? this.lightSurface,
        darkPrimary: darkPrimary ?? this.darkPrimary,
        darkSecondary: darkSecondary ?? this.darkSecondary,
        darkAccent: darkAccent ?? this.darkAccent,
        darkScaffold: darkScaffold ?? this.darkScaffold,
        darkSurface: darkSurface ?? this.darkSurface,
      );

  // ── Built-in presets ────────────────────────────────────────────────────────

  static const defaultPreset = ColorPreset(
    id: 'default',
    name: 'ORIGINAL CRIMINAL',
    isBuiltIn: true,
    lightPrimary: Color(0xFFFF3B30),
    lightSecondary: Color(0xFFFFD60A),
    lightAccent: Color(0xFF00E5FF),
    darkPrimary: Color(0xFFFF3B30),
    darkSecondary: Color(0xFFFFD60A),
    darkAccent: Color(0xFF00E5FF),
    darkScaffold: Color(0xFF0D0D0D),
    darkSurface: Color(0xFF1C1C1C),
  );

  static const List<ColorPreset> builtIn = [
    defaultPreset,

    ColorPreset(
      id: 'communist',
      name: 'COMMUNIST BUDGET',
      isBuiltIn: true,
      lightPrimary: Color(0xFFCC0000),
      lightSecondary: Color(0xFFBBBBBB),
      lightAccent: Color(0xFF888888),
      darkPrimary: Color(0xFFFF3333),
      darkSecondary: Color(0xFFDDDDDD),
      darkAccent: Color(0xFFAAAAAA),
      darkScaffold: Color(0xFF0A0000),
      darkSurface: Color(0xFF160000),
    ),

    ColorPreset(
      id: 'cartel',
      name: 'DRUG LORD FISCAL',
      isBuiltIn: true,
      lightPrimary: Color(0xFF00A550),
      lightSecondary: Color(0xFFFFD700),
      lightAccent: Color(0xFF00CC66),
      darkPrimary: Color(0xFF00CC66),
      darkSecondary: Color(0xFFFFD700),
      darkAccent: Color(0xFF00FF80),
      darkScaffold: Color(0xFF001A00),
      darkSurface: Color(0xFF002800),
    ),

    ColorPreset(
      id: 'depression',
      name: 'FINANCIAL DEPRESSION',
      isBuiltIn: true,
      lightPrimary: Color(0xFF1565C0),
      lightSecondary: Color(0xFF546E7A),
      lightAccent: Color(0xFF4FC3F7),
      darkPrimary: Color(0xFF2196F3),
      darkSecondary: Color(0xFF607D8B),
      darkAccent: Color(0xFF81D4FA),
      darkScaffold: Color(0xFF04080F),
      darkSurface: Color(0xFF0C1428),
    ),

    ColorPreset(
      id: 'clown',
      name: 'UNHINGED INVESTOR',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF1493),
      lightSecondary: Color(0xFF7FFF00),
      lightAccent: Color(0xFFFF6600),
      darkPrimary: Color(0xFFFF1493),
      darkSecondary: Color(0xFF7FFF00),
      darkAccent: Color(0xFFFF6600),
      darkScaffold: Color(0xFF0D0D0D),
      darkSurface: Color(0xFF1C1C1C),
    ),

    ColorPreset(
      id: 'hacker',
      name: 'THE SYSTEM IS A LIE',
      isBuiltIn: true,
      lightPrimary: Color(0xFF00CC33),
      lightSecondary: Color(0xFF009922),
      lightAccent: Color(0xFF00FF41),
      lightScaffold: Color(0xFF001500),
      lightSurface: Color(0xFF003300),
      darkPrimary: Color(0xFF00FF41),
      darkSecondary: Color(0xFF00CC33),
      darkAccent: Color(0xFF00FF41),
      darkScaffold: Color(0xFF000300),
      darkSurface: Color(0xFF001200),
    ),

    ColorPreset(
      id: 'corporate',
      name: 'SOLD MY SOUL',
      isBuiltIn: true,
      lightPrimary: Color(0xFF1B3A6B),
      lightSecondary: Color(0xFF3D7EAA),
      lightAccent: Color(0xFFE57373),
      darkPrimary: Color(0xFF2D5A9E),
      darkSecondary: Color(0xFF4A90C4),
      darkAccent: Color(0xFFEF9A9A),
      darkScaffold: Color(0xFF0A0F1A),
      darkSurface: Color(0xFF141B2E),
    ),

    ColorPreset(
      id: 'cyberpunk',
      name: 'FUTURE BANKRUPT',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF0066),
      lightSecondary: Color(0xFF00FFFF),
      lightAccent: Color(0xFF39FF14),
      lightScaffold: Color(0xFF0D0014),
      lightSurface: Color(0xFF1A0026),
      darkPrimary: Color(0xFFFF0066),
      darkSecondary: Color(0xFF00FFFF),
      darkAccent: Color(0xFF39FF14),
      darkScaffold: Color(0xFF0A0015),
      darkSurface: Color(0xFF150025),
    ),

    ColorPreset(
      id: 'emo',
      name: 'BROKE AND DRAMATIC',
      isBuiltIn: true,
      lightPrimary: Color(0xFF8B0000),
      lightSecondary: Color(0xFF6A0080),
      lightAccent: Color(0xFFCC0000),
      darkPrimary: Color(0xFFCC1111),
      darkSecondary: Color(0xFF9C27B0),
      darkAccent: Color(0xFFFF1744),
      darkScaffold: Color(0xFF050005),
      darkSurface: Color(0xFF100010),
    ),

    ColorPreset(
      id: 'miami',
      name: '1987 MISTAKES',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF6B9E),
      lightSecondary: Color(0xFF00CED1),
      lightAccent: Color(0xFFFF8FAD),
      darkPrimary: Color(0xFFFF6B9E),
      darkSecondary: Color(0xFF00E5D0),
      darkAccent: Color(0xFFFF8FAD),
      darkScaffold: Color(0xFF0A0014),
      darkSurface: Color(0xFF14001E),
    ),

    ColorPreset(
      id: 'space',
      name: 'GALAXY-BRAINED',
      isBuiltIn: true,
      lightPrimary: Color(0xFF9C27B0),
      lightSecondary: Color(0xFF3F51B5),
      lightAccent: Color(0xFFFFC107),
      darkPrimary: Color(0xFFCE93D8),
      darkSecondary: Color(0xFF7986CB),
      darkAccent: Color(0xFFFFD740),
      darkScaffold: Color(0xFF05000F),
      darkSurface: Color(0xFF0F001A),
    ),

    ColorPreset(
      id: 'gay',
      name: 'GAY AS FUCK',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF006E),
      lightSecondary: Color(0xFFFF69B4),
      lightAccent: Color(0xFFFF1493),
      lightScaffold: Color(0xFFFFF0F8),
      lightSurface: Color(0xFFFFE4F0),
      darkPrimary: Color(0xFFFF006E),
      darkSecondary: Color(0xFFFF69B4),
      darkAccent: Color(0xFFFF1493),
      darkScaffold: Color(0xFF1A0010),
      darkSurface: Color(0xFF2D0020),
    ),

    ColorPreset(
      id: 'mcdonalds',
      name: 'MCDONALDS THEME',
      isBuiltIn: true,
      lightPrimary: Color(0xFFDA0000),
      lightSecondary: Color(0xFFFFC300),
      lightAccent: Color(0xFFFF0000),
      lightScaffold: Color(0xFFFF0000),
      lightSurface: Color(0xFFFFEE00),
      darkPrimary: Color(0xFFFF0000),
      darkSecondary: Color(0xFFFFEE00),
      darkAccent: Color(0xFFFF2200),
      darkScaffold: Color(0xFF0D0000),
      darkSurface: Color(0xFF1A0000),
    ),

    ColorPreset(
      id: 'matrix',
      name: 'THE MATRIX',
      isBuiltIn: true,
      lightPrimary: Color(0xFF00FF41),
      lightSecondary: Color(0xFF003B00),
      lightAccent: Color(0xFF00CC33),
      lightScaffold: Color(0xFF000000),
      lightSurface: Color(0xFF001200),
      darkPrimary: Color(0xFF00FF41),
      darkSecondary: Color(0xFF00CC33),
      darkAccent: Color(0xFF00FF41),
      darkScaffold: Color(0xFF000000),
      darkSurface: Color(0xFF001200),
    ),

    ColorPreset(
      id: 'pastel',
      name: 'AN IRONY',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF9AA2),
      lightSecondary: Color(0xFFFFDAC1),
      lightAccent: Color(0xFFB5EAD7),
      lightScaffold: Color(0xFFFFF5F9),
      lightSurface: Color(0xFFFFFFFF),
      darkPrimary: Color(0xFFFFB3BC),
      darkSecondary: Color(0xFFFFE5C9),
      darkAccent: Color(0xFFC5F4E7),
      darkScaffold: Color(0xFF1A0D0F),
      darkSurface: Color(0xFF2D161A),
    ),

    ColorPreset(
      id: 'iykyk',
      name: 'IF YOU KNOW YOU KNOW',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFFA31A),
      lightSecondary: Color(0xFF292929),
      lightAccent: Color(0xFF808080),
      lightSurface: Color(0xFFFFFFFF),
      darkPrimary: Color(0xFFFFA31A),
      darkSecondary: Color(0xFF808080),
      darkAccent: Color(0xFFFFFFFF),
      darkScaffold: Color(0xFF1B1B1B),
      darkSurface: Color(0xFF292929),
    ),

    ColorPreset(
      id: 'windowsxp',
      name: 'WINDOWS XP',
      isBuiltIn: true,
      lightPrimary: Color(0xFF0055E5),
      lightSecondary: Color(0xFF33BB00),
      lightAccent: Color(0xFFFF9900),
      lightScaffold: Color(0xFF3A6EA5),
      lightSurface: Color(0xFFECE9D8),
      darkPrimary: Color(0xFF4488FF),
      darkSecondary: Color(0xFF44CC11),
      darkAccent: Color(0xFFFFAA22),
      darkScaffold: Color(0xFF0A1428),
      darkSurface: Color(0xFF0F1F3D),
    ),

    ColorPreset(
      id: 'hotdog',
      name: 'HOTDOG STAND',
      isBuiltIn: true,
      lightPrimary: Color(0xFFFF0000),
      lightSecondary: Color(0xFFFFFF00),
      lightAccent: Color(0xFFFFFFFF),
      lightScaffold: Color(0xFF000000),
      lightSurface: Color(0xFFFF0000),
      darkPrimary: Color(0xFFFF0000),
      darkSecondary: Color(0xFFFFFF00),
      darkAccent: Color(0xFFFFFFFF),
      darkScaffold: Color(0xFF000000),
      darkSurface: Color(0xFF1A0000),
    ),
  ];

  static ColorPreset? findById(String id, {List<ColorPreset> custom = const []}) {
    final all = [...builtIn, ...custom];
    try {
      return all.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'color_preset.dart';

class AppTheme {
  static const _lightBorder = Color(0xFF111111);
  static const _darkBorder  = Color(0xFF2E2E2E);

  static ThemeData light([ColorPreset preset = ColorPreset.defaultPreset]) {
    final scaffold = preset.lightScaffold ?? AppColors.background;
    final surface  = preset.lightSurface  ?? AppColors.surface;
    final primary  = preset.lightPrimary;
    final secondary = preset.lightSecondary;

    return ThemeData(
      useMaterial3: true,
      extensions: [
        AppColorExtension(
          primary: primary,
          secondary: secondary,
          accent: preset.lightAccent,
        ),
      ],
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
      ).copyWith(
        primary: primary,
        secondary: secondary,
        surface: surface,
        error: AppColors.danger,
        outline: _lightBorder,
      ),
      scaffoldBackgroundColor: scaffold,
      textTheme: AppTypography.textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.dark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.textTheme.headlineMedium?.copyWith(color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        color: surface,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.dark,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: AppTypography.textTheme.labelLarge?.copyWith(letterSpacing: 1.5, fontWeight: FontWeight.w900),
          side: const BorderSide(color: AppColors.dark, width: 2),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.dark,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          side: const BorderSide(color: AppColors.dark, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: _lightBorder, width: 2),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: _lightBorder, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: primary, width: 2.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: AppColors.danger, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        filled: true,
        fillColor: surface,
      ),

      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        side: BorderSide(color: _lightBorder, width: 1.5),
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.dark,
        labelStyle: TextStyle(fontSize: 13),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      dividerTheme: const DividerThemeData(color: _lightBorder, thickness: 2, space: 0),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.dark,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        elevation: 0,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: surface,
      ),

      dialogTheme: DialogThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: surface,
        elevation: 0,
      ),

      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: AppColors.dark,
        contentTextStyle: TextStyle(color: Colors.white),
      ),

      listTileTheme: ListTileThemeData(
        tileColor: surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: const Color(0xFFDDDDDD),
        linearMinHeight: 8,
      ),
    );
  }

  static ThemeData dark([ColorPreset preset = ColorPreset.defaultPreset]) {
    final scaffold = preset.darkScaffold ?? const Color(0xFF0D0D0D);
    final surface  = preset.darkSurface  ?? const Color(0xFF1C1C1C);
    final primary  = preset.darkPrimary;
    final secondary = preset.darkSecondary;

    return ThemeData(
      useMaterial3: true,
      extensions: [
        AppColorExtension(
          primary: primary,
          secondary: secondary,
          accent: preset.darkAccent,
        ),
      ],
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.dark,
      ).copyWith(
        primary: primary,
        secondary: secondary,
        surface: surface,
        error: AppColors.danger,
        outline: _darkBorder,
      ),
      scaffoldBackgroundColor: scaffold,
      textTheme: AppTypography.textTheme,

      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.dark,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.textTheme.headlineMedium?.copyWith(color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        color: surface,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.dark,
          elevation: 0,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          textStyle: AppTypography.textTheme.labelLarge?.copyWith(letterSpacing: 1.5, fontWeight: FontWeight.w900),
          side: const BorderSide(color: Colors.white, width: 2),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          side: const BorderSide(color: Colors.white, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: _darkBorder, width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: _darkBorder, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: primary, width: 2.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: AppColors.danger, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        filled: true,
        fillColor: surface,
      ),

      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        side: BorderSide(color: _darkBorder, width: 1.5),
        backgroundColor: surface,
        selectedColor: Colors.white,
        labelStyle: AppTypography.textTheme.labelLarge?.copyWith(fontSize: 13),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      dividerTheme: DividerThemeData(color: _darkBorder, thickness: 2, space: 0),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.dark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        elevation: 0,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: surface,
      ),

      dialogTheme: DialogThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: surface,
        elevation: 0,
      ),

      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        backgroundColor: Colors.white,
        contentTextStyle: TextStyle(color: AppColors.dark),
      ),

      listTileTheme: ListTileThemeData(
        tileColor: surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: primary,
        linearTrackColor: _darkBorder,
        linearMinHeight: 8,
      ),
    );
  }
}

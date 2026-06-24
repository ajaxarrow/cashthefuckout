import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';

/// Resolves a localized string without needing a widget tree.
/// Use [LocalizedText] when you need a widget with full Text styling.
String resolveLocalized(
  String english, {
  String? taglish,
  String? bisaglish,
  RoastLanguage language = RoastLanguage.english,
}) =>
    switch (language) {
      RoastLanguage.taglish => taglish ?? english,
      RoastLanguage.bisaglish => bisaglish ?? english,
      RoastLanguage.english => english,
    };

/// A [Text] widget that automatically renders in the user's chosen language.
/// Reads language from [settingsProvider] — no need to pass it manually.
///
/// Usage:
/// ```dart
/// LocalizedText(
///   'RECORD A CRIME',
///   taglish: 'MAG-RECORD NG KRIMEN',
///   style: t.headlineMedium,
///   textAlign: TextAlign.center,
/// )
/// ```
class LocalizedText extends ConsumerWidget {
  final String english;
  final String? taglish;
  final String? bisaglish;

  // Text widget parameters
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool? softWrap;
  final StrutStyle? strutStyle;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final String? semanticsLabel;
  final bool? selectionEnabled;

  const LocalizedText(
    this.english, {
    super.key,
    this.taglish,
    this.bisaglish,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.softWrap,
    this.strutStyle,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.semanticsLabel,
    this.selectionEnabled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(settingsProvider).valueOrNull?.roastLanguage
        ?? RoastLanguage.english;

    final resolved = resolveLocalized(
      english,
      taglish: taglish,
      bisaglish: bisaglish,
      language: language,
    );

    return Text(
      resolved,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      strutStyle: strutStyle,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      semanticsLabel: semanticsLabel,
    );
  }
}

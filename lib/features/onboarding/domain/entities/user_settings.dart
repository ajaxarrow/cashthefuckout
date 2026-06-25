import 'package:flutter/material.dart';

enum RoastLanguage {
  english,
  taglish,
  bisaglish;

  String get label => switch (this) {
        RoastLanguage.english => 'ENGLISH',
        RoastLanguage.taglish => 'TAGLISH',
        RoastLanguage.bisaglish => 'BISAGLISH',
      };

  String get sublabel => switch (this) {
        RoastLanguage.english => 'English only',
        RoastLanguage.taglish => 'Filipino + English',
        RoastLanguage.bisaglish => 'Bisaya + English',
      };
}

enum RoastIntensity { gentle, judgmental, unhinged, nuclear }

class UserSettings {
  final String? userName;
  final RoastLanguage roastLanguage;
  final RoastIntensity roastIntensity;
  final bool hasSeenTour;
  final bool guiltTripMode;
  final double largePurchaseThreshold;
  final bool showRoasts;
  final String currencySymbol;
  final ThemeMode themeMode;
  final String selectedPresetId;
  final bool allowEditExpense;

  const UserSettings({
    this.userName,
    required this.roastLanguage,
    required this.roastIntensity,
    this.hasSeenTour = false,
    this.guiltTripMode = false,
    this.largePurchaseThreshold = 1500.0,
    this.showRoasts = true,
    this.currencySymbol = '₱',
    this.themeMode = ThemeMode.system,
    this.selectedPresetId = 'default',
    this.allowEditExpense = false,
  });

  const UserSettings.defaults()
      : userName = null,
        roastLanguage = RoastLanguage.taglish,
        roastIntensity = RoastIntensity.judgmental,
        hasSeenTour = false,
        guiltTripMode = false,
        largePurchaseThreshold = 1500.0,
        showRoasts = true,
        currencySymbol = '₱',
        themeMode = ThemeMode.system,
        selectedPresetId = 'default',
        allowEditExpense = false;

  bool get isBisaglish => roastLanguage == RoastLanguage.bisaglish;
  bool get isTaglish => roastLanguage == RoastLanguage.taglish;
  bool get isEnglish => roastLanguage == RoastLanguage.english;

  UserSettings copyWith({
    String? userName,
    RoastLanguage? roastLanguage,
    RoastIntensity? roastIntensity,
    bool? hasSeenTour,
    bool? guiltTripMode,
    double? largePurchaseThreshold,
    bool? showRoasts,
    String? currencySymbol,
    ThemeMode? themeMode,
    String? selectedPresetId,
    bool? allowEditExpense,
  }) =>
      UserSettings(
        userName: userName ?? this.userName,
        roastLanguage: roastLanguage ?? this.roastLanguage,
        roastIntensity: roastIntensity ?? this.roastIntensity,
        hasSeenTour: hasSeenTour ?? this.hasSeenTour,
        guiltTripMode: guiltTripMode ?? this.guiltTripMode,
        largePurchaseThreshold: largePurchaseThreshold ?? this.largePurchaseThreshold,
        showRoasts: showRoasts ?? this.showRoasts,
        currencySymbol: currencySymbol ?? this.currencySymbol,
        themeMode: themeMode ?? this.themeMode,
        selectedPresetId: selectedPresetId ?? this.selectedPresetId,
        allowEditExpense: allowEditExpense ?? this.allowEditExpense,
      );
}

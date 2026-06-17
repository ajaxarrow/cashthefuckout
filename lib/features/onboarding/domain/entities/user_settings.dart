enum RoastLanguage  { english, filipino, taglish }
enum RoastIntensity { gentle, judgmental, unhinged, nuclear }

class UserSettings {
  final String? userName;
  final RoastLanguage roastLanguage;
  final RoastIntensity roastIntensity;

  const UserSettings({this.userName, required this.roastLanguage, required this.roastIntensity});
  const UserSettings.defaults() : userName = null, roastLanguage = RoastLanguage.taglish, roastIntensity = RoastIntensity.judgmental;

  UserSettings copyWith({String? userName, RoastLanguage? roastLanguage, RoastIntensity? roastIntensity}) =>
      UserSettings(
        userName: userName ?? this.userName,
        roastLanguage: roastLanguage ?? this.roastLanguage,
        roastIntensity: roastIntensity ?? this.roastIntensity,
      );
}

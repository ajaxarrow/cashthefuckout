import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class LocalizedString {
  final String english;
  final String taglish;
  final String bisaglish;

  const LocalizedString({
    required this.english,
    required this.taglish,
    required this.bisaglish,
  });

  String getText(RoastLanguage lang) => switch (lang) {
        RoastLanguage.taglish => taglish,
        RoastLanguage.bisaglish => bisaglish,
        RoastLanguage.english => english,
      };
}

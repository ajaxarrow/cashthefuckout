import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class RoastContext {
  final String? userName;
  final RoastLanguage language;
  final RoastIntensity intensity;
  final double amount;
  final String categoryName;

  const RoastContext({
    required this.userName,
    required this.language,
    required this.intensity,
    required this.amount,
    required this.categoryName,
  });

  String get name => userName ?? 'Boss';
  String get amountStr => '₱${amount.toStringAsFixed(0)}';
}

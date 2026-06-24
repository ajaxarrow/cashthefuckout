import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class RoastContext {
  final String? userName;
  final RoastLanguage language;
  final RoastIntensity intensity;
  final double amount;
  final String categoryName;
  final String? merchant;
  final int repeatCount;

  const RoastContext({
    required this.userName,
    required this.language,
    required this.intensity,
    required this.amount,
    required this.categoryName,
    this.merchant,
    this.repeatCount = 0,
  });

  String get name => userName ?? 'Boss';
  String get amountStr => '₱${amount.toStringAsFixed(0)}';

  RoastContext copyWith({
    String? merchant,
    int? repeatCount,
  }) => RoastContext(
    userName: userName,
    language: language,
    intensity: intensity,
    amount: amount,
    categoryName: categoryName,
    merchant: merchant ?? this.merchant,
    repeatCount: repeatCount ?? this.repeatCount,
  );
}

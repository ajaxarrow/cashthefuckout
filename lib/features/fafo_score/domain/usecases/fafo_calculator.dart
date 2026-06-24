import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class FafoLevel {
  final Map<RoastLanguage, String> labels;
  final Map<RoastLanguage, String> descriptions;
  const FafoLevel({required this.labels, required this.descriptions});

  String getLabel(RoastLanguage lang) =>
      labels[lang] ?? labels[RoastLanguage.english]!;
  String getDescription(RoastLanguage lang) =>
      descriptions[lang] ?? descriptions[RoastLanguage.english]!;
}

class FafoInput {
  final double savingsRate;           // 0.0–1.0
  final double budgetComplianceRate;  // 0.0–1.0
  final int impulsePurchaseCount;
  final int savingsWithdrawalCount;
  final int overspendCount;
  final double spendingVariance;      // 0.0–1.0

  const FafoInput({
    required this.savingsRate,
    required this.budgetComplianceRate,
    required this.impulsePurchaseCount,
    required this.savingsWithdrawalCount,
    required this.overspendCount,
    required this.spendingVariance,
  });
}

class FafoCalculator {
  const FafoCalculator();

  // Weighted formula:
  // (1-savingsRate)*30 + (1-budgetComplianceRate)*25
  // + overspends*3 (cap 15) + savingsWithdrawals*8 (cap 16)
  // + impulseCount (cap 10) + variance*4
  // Clamped 0–100
  int calculate(FafoInput i) {
    double s = 0;
    s += (1 - i.savingsRate.clamp(0, 1)) * 30;
    s += (1 - i.budgetComplianceRate.clamp(0, 1)) * 25;
    s += (i.overspendCount * 3).clamp(0, 15).toDouble();
    s += (i.savingsWithdrawalCount * 8).clamp(0, 16).toDouble();
    s += i.impulsePurchaseCount.clamp(0, 10).toDouble();
    s += i.spendingVariance.clamp(0, 1) * 4;
    return s.round().clamp(0, 100);
  }

  FafoLevel levelData(int score) => switch (score) {
    <= 20 => const FafoLevel(
      labels: {
        RoastLanguage.english:   'Financial Monk',
        RoastLanguage.taglish:   'Financial Monk',
        RoastLanguage.bisaglish: 'Financial Monk',
      },
      descriptions: {
        RoastLanguage.english:   'Suspiciously responsible.',
        RoastLanguage.taglish:   'Suspiciously responsible.',
        RoastLanguage.bisaglish: 'Suspiciously responsible.',
      },
    ),
    <= 40 => const FafoLevel(
      labels: {
        RoastLanguage.english:   'Functioning Adult',
        RoastLanguage.taglish:   'Functioning Adult',
        RoastLanguage.bisaglish: 'Functioning Adult',
      },
      descriptions: {
        RoastLanguage.english:   'You are behaving.',
        RoastLanguage.taglish:   'Nakakapagtakang responsable ka maghandle ng expenses mo',
        RoastLanguage.bisaglish: 'Responsable ra ka mugunit ug kwarta. Dili katuohan',
      },
    ),
    <= 60 => const FafoLevel(
      labels: {
        RoastLanguage.english:   'Questionable',
        RoastLanguage.taglish:   'Questionable',
        RoastLanguage.bisaglish: 'Questionable',
      },
      descriptions: {
        RoastLanguage.english:   'We should talk.',
        RoastLanguage.taglish:   'We should talk.',
        RoastLanguage.bisaglish: 'Murag di na ni maayo',
      },
    ),
    <= 80 => const FafoLevel(
      labels: {
        RoastLanguage.english:   'Financial Menace',
        RoastLanguage.taglish:   'Alipin ng Salapi',
        RoastLanguage.bisaglish: 'Gastador nga Giatay',
      },
      descriptions: {
        RoastLanguage.english:   'The warning signs were there.',
        RoastLanguage.taglish:   'The warning signs were there.',
        RoastLanguage.bisaglish: 'The warning signs were there.',
      },
    ),
    _ => const FafoLevel(
      labels: {
        RoastLanguage.english:   'Absolute Goblin',
        RoastLanguage.taglish:   'Absolute Goblin',
        RoastLanguage.bisaglish: 'Absolute Goblin',
      },
      descriptions: {
        RoastLanguage.english:   'You are one purchase away from becoming a cautionary tale.',
        RoastLanguage.taglish:   'Feeling may confidential funds ampota. Gastador yarn?',
        RoastLanguage.bisaglish: 'Yawaas buang oy mura mag naay confidential funds',
      },
    ),
  };

  // Backward-compat English accessors (used by legacy call sites)
  String levelLabel(int score) => levelData(score).getLabel(RoastLanguage.english);
  String levelDescription(int score) => levelData(score).getDescription(RoastLanguage.english);

  String levelColor(int score) => switch (score) {
    <= 40 => 'green',
    <= 60 => 'yellow',
    _     => 'red',
  };
}

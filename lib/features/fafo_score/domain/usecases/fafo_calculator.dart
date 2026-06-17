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

  String levelLabel(int score) => switch (score) {
    <= 20 => 'Financial Monk',
    <= 40 => 'Functioning Adult',
    <= 60 => 'Questionable',
    <= 80 => 'Financial Menace',
    _     => 'Absolute Goblin',
  };

  String levelDescription(int score) => switch (score) {
    <= 20 => 'Suspiciously responsible.',
    <= 40 => 'You are behaving.',
    <= 60 => 'We should talk.',
    <= 80 => 'The warning signs were there.',
    _     => 'You are one purchase away from becoming a cautionary tale.',
  };

  // Returns a color hint string for the gauge
  String levelColor(int score) => switch (score) {
    <= 40 => 'green',
    <= 60 => 'yellow',
    _     => 'red',
  };
}

class FinancialPersonality {
  final String key;
  final String title;
  final String description;
  final String emoji;

  const FinancialPersonality({
    required this.key,
    required this.title,
    required this.description,
    required this.emoji,
  });

  static const profiles = <String, FinancialPersonality>{
    'book_goblin': FinancialPersonality(
      key: 'book_goblin',
      title: 'Book Goblin',
      emoji: '📚',
      description:
          'You buy books faster than you read them. Your TBR pile is a monument to good intentions and poor execution.',
    ),
    'food_panda_investor': FinancialPersonality(
      key: 'food_panda_investor',
      title: 'Food Panda Investor',
      emoji: '🛵',
      description:
          'You invest heavily in the food delivery industry. Your portfolio: mostly delivery fees.',
    ),
    'savings_hoarder': FinancialPersonality(
      key: 'savings_hoarder',
      title: 'Savings Hoarder',
      emoji: '🐷',
      description:
          'You save money with suspicious dedication. Either disciplined or terrified. Both valid.',
    ),
    'impulse_assassin': FinancialPersonality(
      key: 'impulse_assassin',
      title: 'Impulse Assassin',
      emoji: '🔫',
      description:
          'You see it, you buy it. The budget never saw it coming. Classic impulse assassin behavior.',
    ),
    'budget_speedrunner': FinancialPersonality(
      key: 'budget_speedrunner',
      title: 'Budget Speedrunner',
      emoji: '💨',
      description:
          'You go through your budget at unprecedented speed. Any% run, no glitches needed.',
    ),
    'balanced': FinancialPersonality(
      key: 'balanced',
      title: 'Mysteriously Balanced',
      emoji: '⚖️',
      description:
          'Your spending is balanced across categories. Suspicious. We\'re watching you.',
    ),
  };

  static FinancialPersonality forKey(String key) =>
      profiles[key] ?? profiles['balanced']!;
}

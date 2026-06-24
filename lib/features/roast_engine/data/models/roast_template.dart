class RoastTemplate {
  final String templateId;
  final String category; // 'expense', 'overspend', 'savings', 'withdrawal', 'large_purchase', 'monthly_report'
  final String categoryKey; // 'food_delivery', 'groceries', etc. Empty string means applies to all
  final String language; // 'english', 'taglish', 'bisaglish'
  final String text;
  final Set<String> intensities; // 'gentle', 'judgmental', 'unhinged', 'nuclear' - empty means applies to all

  const RoastTemplate({
    required this.templateId,
    required this.category,
    required this.categoryKey,
    required this.language,
    required this.text,
    required this.intensities,
  });

  bool appliesToIntensity(String intensity) => intensities.isEmpty || intensities.contains(intensity);
  bool appliesToAllIntensities() => intensities.isEmpty;
}

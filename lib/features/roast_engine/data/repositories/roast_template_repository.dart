import 'dart:math';
import '../models/roast_template.dart';
import '../templates/templates.dart';

class RoastTemplateRepository {
  static final _rng = Random();

  static List<RoastTemplate> getTemplatesForCategory(String category, String language) {
    return RoastTemplates.getByCategoryAndLanguage(category, language);
  }

  static List<RoastTemplate> getTemplatesForCategoryKey(String category, String categoryKey, String language) {
    final templates = getTemplatesForCategory(category, language);
    return templates.where((t) => t.categoryKey == categoryKey || t.categoryKey == '').toList();
  }

  static List<RoastTemplate> filterByIntensity(List<RoastTemplate> templates, String intensity) {
    final filtered = templates.where((t) => t.appliesToIntensity(intensity)).toList();
    return filtered.isNotEmpty ? filtered : templates;
  }

  static String pickRandomTemplate(List<RoastTemplate> templates) {
    if (templates.isEmpty) return '';
    return templates[_rng.nextInt(templates.length)].text;
  }

  /// Picks a template deterministically using [seed] — same seed always returns
  /// the same template from [templates]. Used to keep timeline roasts stable.
  static String pickTemplateSeeded(List<RoastTemplate> templates, int seed) {
    if (templates.isEmpty) return '';
    return templates[seed.abs() % templates.length].text;
  }

  static String getAndShuffleTemplate(String category, String categoryKey, String language, String intensity) {
    var templates = getTemplatesForCategoryKey(category, categoryKey, language);
    templates = filterByIntensity(templates, intensity);
    return pickRandomTemplate(templates);
  }

  static Map<String, List<RoastTemplate>> getAllTemplatesByCategory(String language) {
    final templates = RoastTemplates.getByLanguage(language);
    final grouped = <String, List<RoastTemplate>>{};

    for (final template in templates) {
      grouped.putIfAbsent(template.category, () => []).add(template);
    }

    return grouped;
  }
}

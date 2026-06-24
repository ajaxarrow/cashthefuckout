import '../../models/roast_template.dart';

class LargePurchaseEnglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'en_large_1',
      category: 'large_purchase',
      categoryKey: '',
      language: 'english',
      text: '\${name}, that\'s \${amount}. Big purchase energy. Hope it was worth it.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_large_2',
      category: 'large_purchase',
      categoryKey: '',
      language: 'english',
      text: 'Large purchase detected: \${amount}. Your account is in pain but your happiness is temporary.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_large_3',
      category: 'large_purchase',
      categoryKey: '',
      language: 'english',
      text: '\${amount}. That\'s a lot. Hoping this was planned and not a mood.',
      intensities: {},
    ),
  ];
}

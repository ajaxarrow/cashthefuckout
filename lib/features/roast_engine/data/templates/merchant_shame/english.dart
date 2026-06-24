import '../../models/roast_template.dart';

class MerchantShameEnglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'en_ms_1',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: '\${merchant} again? At this point just give them your salary directly.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_ms_2',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: 'You\'ve been to \${merchant} \${count} times. They know your order. They know your sins.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_ms_3',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: '\${merchant} has seen more of your money than your savings account has. Think about that.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_ms_4',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: 'Back at \${merchant}. Your money has a favorite place to die and we both know where it is.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_ms_5',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: '\${name}, \${merchant} visit #\${count}. This isn\'t a purchase anymore. This is a subscription.',
      intensities: {'unhinged', 'nuclear'},
    ),
    RoastTemplate(
      templateId: 'en_ms_6',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: 'Oh look. \${merchant}. Again. Wild. Completely unexpected. No one saw this coming.',
      intensities: {'judgmental', 'unhinged', 'nuclear'},
    ),
    RoastTemplate(
      templateId: 'en_ms_7',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'english',
      text: '\${amount} to \${merchant}. That\'s \${count} crimes at the same location. Sentimental.',
      intensities: {'judgmental', 'unhinged', 'nuclear'},
    ),
  ];
}

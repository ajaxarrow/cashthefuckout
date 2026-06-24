import '../../models/roast_template.dart';

class WithdrawalEnglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'en_with_1',
      category: 'withdrawal',
      categoryKey: '',
      language: 'english',
      text: '\${name}, you withdrew from savings. The emergency was... what exactly?',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_with_2',
      category: 'withdrawal',
      categoryKey: '',
      language: 'english',
      text: 'Savings withdrawal detected. The piggy bank did not consent.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_with_3',
      category: 'withdrawal',
      categoryKey: '',
      language: 'english',
      text: 'You raided the savings. Again. \${name}, this is a pattern.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_with_heavy',
      category: 'withdrawal',
      categoryKey: '',
      language: 'english',
      text: 'For fuck\'s sake \${name}, how many times you need to withdraw your savings before you learn? This is a financial crisis in the making.',
      intensities: {'nuclear', 'unhinged'},
    ),
    RoastTemplate(
      templateId: 'en_with_heavy_2',
      category: 'withdrawal',
      categoryKey: '',
      language: 'english',
      text: '\${name} WITHDREW FROM SAVINGS. This is a cry for help and also a financial red flag.',
      intensities: {'nuclear', 'unhinged'},
    ),
  ];
}

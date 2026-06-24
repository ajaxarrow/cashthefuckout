import '../../models/roast_template.dart';

class MerchantShameBisaglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'bs_ms_1',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'bisaglish',
      text: 'Giatay, \${merchant} na pud? Tanan nimong sweldo diri na niadto.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'bs_ms_2',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'bisaglish',
      text: '\${count} na ka gabalik-balik sa \${merchant}, pisteng giatay.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'bs_ms_3',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'bisaglish',
      text: '\${merchant} pud. Pirme nalang ka diri. Wala nay pagbag-o.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'bs_ms_4',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'bisaglish',
      text: 'Gamay nalang gani ka kag sweldo, sa \${merchant} pa gyud padulong tanan',
      intensities: {'judgmental', 'unhinged', 'nuclear'},
    )
  ];
}

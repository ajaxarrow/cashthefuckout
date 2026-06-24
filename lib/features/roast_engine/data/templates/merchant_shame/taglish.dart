import '../../models/roast_template.dart';

class MerchantShameTaglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'tl_ms_1',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: '\${merchant} ulit? \${name}, i-direct deposit mo na lang ang sahod mo doon.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_ms_2',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: 'Ika-\${count} na yan sa \${merchant} ngayong period. Suki ka na nila. Alam na nila ang order mo.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_ms_3',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: '\${merchant} na naman. Hindi ka ba tinatanong ng wallet mo kung okay ka lang?',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_ms_4',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: 'Babalik ka na naman sa \${merchant}. Paldo na naman mga kapitalista',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_ms_5',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: '\${amount} kay \${merchant}. \${count} beses na. Hindi na to purchase — subscription na to.',
      intensities: {'unhinged', 'nuclear'},
    ),
    RoastTemplate(
      templateId: 'tl_ms_6',
      category: 'merchant_shame',
      categoryKey: '',
      language: 'taglish',
      text: 'Nakaka-amaze. \${merchant} fanatic ka na ah. Pag isang beses okay lang eh, pero pag nakakarami parang adiksyon na ata yan tol',
      intensities: {'judgmental', 'unhinged', 'nuclear'},
    ),
  ];
}

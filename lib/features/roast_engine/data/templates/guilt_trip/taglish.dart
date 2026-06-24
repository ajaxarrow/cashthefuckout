import '../../models/roast_template.dart';

class GuiltTripTaglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'gt_tl_1',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'taglish',
      text: 'Okay lang yan. \${amount} lang naman sa \${category}. Hindi naman kailangan ng ipon, diba?',
      intensities: {'gentle'},
    ),
    RoastTemplate(
      templateId: 'gt_tl_2',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'taglish',
      text: '\${amount} sa \${category} ulit. Hindi ka ba tired ng ganito? Ang wallet mo, tired na.',
      intensities: {'judgmental'},
    ),
    RoastTemplate(
      templateId: 'gt_tl_3',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'taglish',
      text: 'SERYOSO?? \${amount} SA \${category}?? Yung future mo, naghihintay sa sulok, nag-iiyak, hindi alam kung bakit.',
      intensities: {'unhinged'},
    ),
    RoastTemplate(
      templateId: 'gt_tl_4',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'taglish',
      text: '\${amount} sa \${category}. Congrats. Pinili mo ang \${category} kaysa sa iyong kinabukasan. I-lagay natin sa epitaph mo.',
      intensities: {'nuclear'},
    ),
    RoastTemplate(
      templateId: 'gt_tl_5',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'taglish',
      text: 'Bawat gastos mo sa \${category} ay piso na wala sa ipon mo. Just saying.',
      intensities: {'gentle', 'judgmental'},
    ),
  ];
}

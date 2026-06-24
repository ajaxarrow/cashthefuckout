import '../../models/roast_template.dart';

class GuiltTripBisaglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'gt_bs_1',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'bisaglish',
      text: 'Okay ra na siya. \${amount} ra man sa \${category}. Dili man kinahanglan ug savings, no?',
      intensities: {'gentle'},
    ),
    RoastTemplate(
      templateId: 'gt_bs_2',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'bisaglish',
      text: '\${amount} sa \${category}? Grabe ka. Ang wallet nimo, nagaiyak na pud.',
      intensities: {'judgmental'},
    ),
    RoastTemplate(
      templateId: 'gt_bs_3',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'bisaglish',
      text: 'SERYOSO?! \${amount} SA \${category}?! Ang imong future self, nagaiyak somewhere, wala kabalo kung ngano.',
      intensities: {'unhinged'},
    ),
    RoastTemplate(
      templateId: 'gt_bs_4',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'bisaglish',
      text: '\${amount} sa \${category}. Gi-choose nimo ang \${category} kaysa imong kaugmaon. Ibutang nato sa imong epitaph.',
      intensities: {'nuclear'},
    ),
  ];
}

import '../../models/roast_template.dart';

class MonthlyReportTaglishTemplates {
  static const List<RoastTemplate> templates = [
    // Monk level
    RoastTemplate(
      templateId: 'tl_report_monk_1',
      category: 'monthly_report',
      categoryKey: 'monk',
      language: 'taglish',
      text: 'FAFO Score: \${score}. Responsable hai. Keep it up. \${name}',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_report_monk_2',
      category: 'monthly_report',
      categoryKey: 'monk',
      language: 'taglish',
      text: 'Monthly report: halos walang financial crimes. \${name}, bago to ha. Congrats bes.',
      intensities: {},
    ),
    // Functional
    RoastTemplate(
      templateId: 'tl_report_func_1',
      category: 'monthly_report',
      categoryKey: 'functional',
      language: 'taglish',
      text: '\${name}, FAFO Score: \${score}. Functioning adult detected. Keep it up.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_report_func_2',
      category: 'monthly_report',
      categoryKey: 'functional',
      language: 'taglish',
      text: 'Mostly nasa budget ka this month. \${name}, that\'s character development.',
      intensities: {},
    ),
    // Questionable
    RoastTemplate(
      templateId: 'tl_report_quest_1',
      category: 'monthly_report',
      categoryKey: 'questionable',
      language: 'taglish',
      text: '\${name}, FAFO Score: \${score}. Kailangan na ata nating pag-usapan mga desisyon mo sa buhay.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_report_quest_2',
      category: 'monthly_report',
      categoryKey: 'questionable',
      language: 'taglish',
      text: 'Monthly verdict: Questionable. \${name}, you tried. Konti.',
      intensities: {},
    ),
    // Menace
    RoastTemplate(
      templateId: 'tl_report_men_1',
      category: 'monthly_report',
      categoryKey: 'menace',
      language: 'taglish',
      text: '\${name}, FAFO Score: \${score}. Financial Menace. Ano tingin mo sa budget mo, pang aesthetic lang?',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_report_men_2',
      category: 'monthly_report',
      categoryKey: 'menace',
      language: 'taglish',
      text: 'Disappointed, but not surprised, \${name}. FAFO Score: \${score}.',
      intensities: {},
    ),
    // Goblin
    RoastTemplate(
      templateId: 'tl_report_gob_1',
      category: 'monthly_report',
      categoryKey: 'goblin',
      language: 'taglish',
      text: '\${name}, FAFO Score: \${score}. Tangingang yan. I-delete mo na lang ang app na ito. Download-download ka pa pero di mo pa rin alam mag-save.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'tl_report_gob_2',
      category: 'monthly_report',
      categoryKey: 'goblin',
      language: 'taglish',
      text: 'Monthly report: \${name}, isa kang nakakabahalang nilalang. FAFO Score: \${score}. Kung tumatagos lang iyong kamao ko sa screen. Matagal ka nang may eye bag',
      intensities: {},
    ),
  ];
}

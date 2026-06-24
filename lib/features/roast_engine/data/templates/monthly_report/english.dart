import '../../models/roast_template.dart';

class MonthlyReportEnglishTemplates {
  static const List<RoastTemplate> templates = [
    // Monk level (0-20)
    RoastTemplate(
      templateId: 'en_report_monk_1',
      category: 'monthly_report',
      categoryKey: 'monk',
      language: 'english',
      text: '\${name}, FAFO Score: \${score}. You are suspiciously responsible. We\'re watching you.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_report_monk_2',
      category: 'monthly_report',
      categoryKey: 'monk',
      language: 'english',
      text: 'Monthly report: almost no financial crimes. \${name}, are you okay? This is unusual.',
      intensities: {},
    ),
    // Functional (21-40)
    RoastTemplate(
      templateId: 'en_report_func_1',
      category: 'monthly_report',
      categoryKey: 'functional',
      language: 'english',
      text: '\${name}, FAFO Score: \${score}. Functioning adult behavior. Keep this up.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_report_func_2',
      category: 'monthly_report',
      categoryKey: 'functional',
      language: 'english',
      text: 'You mostly stayed in budget this month. \${name}, this is what we call "growth."',
      intensities: {},
    ),
    // Questionable (41-60)
    RoastTemplate(
      templateId: 'en_report_quest_1',
      category: 'monthly_report',
      categoryKey: 'questionable',
      language: 'english',
      text: '\${name}, FAFO Score: \${score}. We need to talk about your financial choices.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_report_quest_2',
      category: 'monthly_report',
      categoryKey: 'questionable',
      language: 'english',
      text: 'Monthly verdict: Questionable. \${name}, you tried. Sort of.',
      intensities: {},
    ),
    // Menace (61-80)
    RoastTemplate(
      templateId: 'en_report_men_1',
      category: 'monthly_report',
      categoryKey: 'menace',
      language: 'english',
      text: '\${name}, FAFO Score: \${score}. Financial Menace. The budget was decorative to you.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_report_men_2',
      category: 'monthly_report',
      categoryKey: 'menace',
      language: 'english',
      text: 'This month was a crime scene, \${name}. FAFO Score: \${score}. We have evidence.',
      intensities: {},
    ),
    // Goblin (81+)
    RoastTemplate(
      templateId: 'en_report_gob_1',
      category: 'monthly_report',
      categoryKey: 'goblin',
      language: 'english',
      text: '\${name}, FAFO Score: \${score}. Absolute Goblin energy. Unmatched. Concerning.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_report_gob_2',
      category: 'monthly_report',
      categoryKey: 'goblin',
      language: 'english',
      text: 'Monthly report: \${name}, you are a cautionary tale. FAFO Score: \${score}. Incredible.',
      intensities: {},
    ),
  ];
}

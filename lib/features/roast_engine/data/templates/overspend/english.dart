import '../../models/roast_template.dart';

class OverspendEnglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'en_over_1',
      category: 'overspend',
      categoryKey: '',
      language: 'english',
      text: '\${name}, you just blew past your budget. The plan was just a suggestion to you, wasn\'t it?',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_over_2',
      category: 'overspend',
      categoryKey: '',
      language: 'english',
      text: 'My expectations were low but what the actual fuck',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_over_3',
      category: 'overspend',
      categoryKey: '',
      language: 'english',
      text: 'You went over budget. Not surprising. Disappointing, but not surprising.',
      intensities: {},
    ),
    RoastTemplate(
      templateId: 'en_over_heavy',
      category: 'overspend',
      categoryKey: '',
      language: 'english',
      text: '\${name}, the AUDACITY. You didn\'t just miss the budget — you ignored it, stepped over it, and kept walking.',
      intensities: {'nuclear', 'unhinged'},
    ),
  ];
}

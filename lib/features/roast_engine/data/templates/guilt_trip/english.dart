import '../../models/roast_template.dart';

class GuiltTripEnglishTemplates {
  static const List<RoastTemplate> templates = [
    RoastTemplate(
      templateId: 'gt_en_1',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: 'You just spent \${amount} on \${category}. That\'s fine. Totally fine. It\'s not like you had goals or anything.',
      intensities: {'gentle'},
    ),
    RoastTemplate(
      templateId: 'gt_en_2',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: '\${amount} on \${category}. Do you actually enjoy being broke, or is this accidental?',
      intensities: {'judgmental'},
    ),
    RoastTemplate(
      templateId: 'gt_en_3',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: 'ANOTHER \${amount}??? ON \${category}?? Your future self is somewhere crying and doesn\'t even know why yet.',
      intensities: {'unhinged'},
    ),
    RoastTemplate(
      templateId: 'gt_en_4',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: '\${amount} on \${category}. CONGRATULATIONS. You have officially chosen \${category} over your own financial survival. We\'ll put it on your tombstone.',
      intensities: {'nuclear'},
    ),
    RoastTemplate(
      templateId: 'gt_en_5',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: 'Every peso you spend on \${category} is a peso your future self won\'t have. Just so you know.',
      intensities: {'gentle', 'judgmental'},
    ),
    RoastTemplate(
      templateId: 'gt_en_6',
      category: 'guilt_trip',
      categoryKey: '',
      language: 'english',
      text: '\${amount} gone. Just like that. Just like all the other ones. \${category} wins again.',
      intensities: {'judgmental', 'unhinged', 'nuclear'},
    ),
  ];
}

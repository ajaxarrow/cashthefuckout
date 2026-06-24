import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

class FinancialPersonality {
  final String key;
  final String title;
  final String iconName;
  final Map<RoastLanguage, String> descriptions;

  const FinancialPersonality({
    required this.key,
    required this.title,
    required this.iconName,
    required this.descriptions,
  });

  String getDescription(RoastLanguage language) =>
      descriptions[language] ?? descriptions[RoastLanguage.english] ?? '';

  static const profiles = <String, FinancialPersonality>{
    'book_goblin': FinancialPersonality(
      key: 'book_goblin',
      title: 'Book Goblin',
      iconName: 'books',
      descriptions: {
        RoastLanguage.english:
            'You buy books faster than you read them. Your TBR pile is a monument to good intentions and poor execution.',
        RoastLanguage.taglish:
            'Bumibili ka ng libro mas mabilis kaysa basahin mo. Ang TBR pile mo ay alaala ng pangarap na hindi natutuo.',
        RoastLanguage.bisaglish:
            'Bumili ka ng libro mas mabilis kaysa basahin. Ang TBR pile mo ay kuwento ng pag-ibig at pagsisikap.',
      },
    ),
    'food_panda_investor': FinancialPersonality(
      key: 'food_panda_investor',
      title: 'Food Delivery Investor',
      iconName: 'motorcycle',
      descriptions: {
        RoastLanguage.english:
            'You invest heavily in the food delivery industry. Your portfolio: mostly delivery fees and regret.',
        RoastLanguage.taglish:
            'Nag-i-invest ka ng malaki sa food delivery industry. Ang portfolio mo: mainly delivery fees at pagsisisi.',
        RoastLanguage.bisaglish:
            'Nag-i-invest ka sa food delivery. Ang portfolio mo: delivery riders at empty wallet.',
      },
    ),
    'online_shopaholic': FinancialPersonality(
      key: 'online_shopaholic',
      title: 'Online Shopaholic',
      iconName: 'shoppingCart',
      descriptions: {
        RoastLanguage.english:
            'Your wishlist has a wishlist. The delivery driver knows your address better than your family does.',
        RoastLanguage.taglish:
            'Ang wishlist mo ay may sariling wishlist. Ang delivery driver ay kilala ang address mo better than family.',
        RoastLanguage.bisaglish:
            'Ang wishlist mo ay may wishlist din. Ang delivery guy ay regular na sa bahay mo.',
      },
    ),
    'savings_hoarder': FinancialPersonality(
      key: 'savings_hoarder',
      title: 'Savings Hoarder',
      iconName: 'piggyBank',
      descriptions: {
        RoastLanguage.english:
            'You save money with suspicious dedication. Either disciplined or terrified of spending. Both valid.',
        RoastLanguage.taglish:
            'Nag-i-ipon ka ng money na parang may takot. Tama ka lang o takot lang? Pareho ay valid.',
        RoastLanguage.bisaglish:
            'Nag-i-ipon ka na parang scary. Disciplined ka or takot? Both reasonable kasi.',
      },
    ),
    'impulse_assassin': FinancialPersonality(
      key: 'impulse_assassin',
      title: 'Impulse Assassin',
      iconName: 'lightning',
      descriptions: {
        RoastLanguage.english:
            'You see it, you buy it. The budget never stood a chance. Classic impulse assassin behavior.',
        RoastLanguage.taglish:
            'Nakita mo, binili mo na. Walang pagkakataon ang budget. Tipiko ng impulse assassin ka.',
        RoastLanguage.bisaglish:
            'Nakita, bili na agad. Ang budget ay walang chance. Classic impulse killer ka.',
      },
    ),
    'budget_speedrunner': FinancialPersonality(
      key: 'budget_speedrunner',
      title: 'Budget Speedrunner',
      iconName: 'arrowsCounterClockwise',
      descriptions: {
        RoastLanguage.english:
            'You go through your budget at unprecedented speed. Any% run of monthly finances, no glitches needed.',
        RoastLanguage.taglish:
            'Napupunta ang budget mo sa bilis na walang kapantay. Any% speedrun ng monthly expenses mo.',
        RoastLanguage.bisaglish:
            'Maubos mo ang budget ng mabilis. Speedrun ka lang talaga ng pera.',
      },
    ),
    'balanced': FinancialPersonality(
      key: 'balanced',
      title: 'Mysteriously Balanced',
      iconName: 'scales',
      descriptions: {
        RoastLanguage.english:
            'Your spending is balanced across categories. Suspicious. We\'re watching you.',
        RoastLanguage.taglish:
            'Balanced ang gastos mo sa lahat. Suspicious. Bantay namin ka.',
        RoastLanguage.bisaglish:
            'Mao nay sakto, balanse ra nga gasto ba. Tho weird ug di katuohan, congrats gihapon',
      },
    ),
  };

  static FinancialPersonality forKey(String key) =>
      profiles[key] ?? profiles['balanced']!;
}

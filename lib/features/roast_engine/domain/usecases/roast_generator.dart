import 'dart:math';
import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';

class RoastGenerator {
  const RoastGenerator();

  static final _rng = Random();

  String forExpense(RoastContext ctx) {
    final key = _categoryKey(ctx.categoryName);
    return _pick(_expenseTemplates(ctx, key));
  }

  String forOverspend(RoastContext ctx) => _pick(_overspendTemplates(ctx));

  String forSavings(RoastContext ctx) => _pick(_savingsTemplates(ctx));

  String forSavingsWithdrawal(RoastContext ctx) => _pick(_withdrawalTemplates(ctx));

  String forLargePurchase(RoastContext ctx) => _pick(_largePurchaseTemplates(ctx));

  String forMonthlyReport(RoastContext ctx, {required int fafoScore}) =>
      _pick(_monthlyReportTemplates(ctx, fafoScore));

  static String _pick(List<String> templates) =>
      templates[_rng.nextInt(templates.length)];

  static String _categoryKey(String categoryName) {
    final lower = categoryName.toLowerCase();
    if (lower.contains('food delivery') || lower.contains('delivery')) return 'food_delivery';
    if (lower.contains('groceries') || lower.contains('grocery')) return 'groceries';
    if (lower.contains('book')) return 'books';
    if (lower.contains('savings')) return 'savings';
    if (lower.contains('luho') || lower.contains('luxury')) return 'luho';
    if (lower.contains('transport')) return 'transport';
    if (lower.contains('investment')) return 'investment';
    if (lower.contains('bad decision')) return 'bad_decisions';
    return 'general';
  }

  List<String> _expenseTemplates(RoastContext ctx, String key) {
    switch (ctx.language) {
      case RoastLanguage.english:
        return _expenseEnglish(ctx, key);
      case RoastLanguage.filipino:
        return _expenseFilipino(ctx, key);
      case RoastLanguage.taglish:
        return _expenseTaglish(ctx, key);
    }
  }

  List<String> _expenseEnglish(RoastContext ctx, String key) {
    final base = switch (key) {
      'food_delivery' => [
          '${ctx.name}, you spent ${ctx.amountStr} on food delivery. The kitchen called. It says it misses you.',
          'Another food delivery. Your future self is crying into instant noodles right now.',
          '${ctx.amountStr} for someone to bring you food. The ancestors are disappointed.',
        ],
      'groceries' => [
          '${ctx.name} bought groceries for ${ctx.amountStr}. Bold of you to assume you\'ll cook.',
          'Groceries! Great. At least some of those will rot before you use them.',
          '${ctx.amountStr} on groceries. The delivery apps have your real loyalty.',
        ],
      'books' => [
          '${ctx.name}, ${ctx.amountStr} on books you will definitely read this weekend.',
          'Another book. The TBR pile grows. The bank account shrinks. Correlation detected.',
          '${ctx.amountStr} for books. Nothing says "I have my life together" like unread books stacking up.',
        ],
      'luho' => [
          '${ctx.name}, ${ctx.amountStr} on luxury. Living your best life while budgeting your worst.',
          'Luho detected. ${ctx.amountStr}. Your savings account filed a police report.',
          'Treating yourself to ${ctx.amountStr} of pure, uncut financial chaos.',
        ],
      'transport' => [
          '${ctx.name}, ${ctx.amountStr} on transport. Waze couldn\'t navigate you away from this decision.',
          'Transportation expense logged: ${ctx.amountStr}. The commute to broke just got shorter.',
          '${ctx.amountStr} to get somewhere. At this rate, home will be the only destination you can afford.',
        ],
      'bad_decisions' => [
          '${ctx.name}, you categorized this as a bad decision. At least you\'re self-aware.',
          '${ctx.amountStr} under "bad decisions." Respect for the honesty.',
          'Tagged as a bad decision before it was even saved. ${ctx.amountStr}. Growth.',
        ],
      _ => [
          '${ctx.name} spent ${ctx.amountStr}. Your bank account is taking notes.',
          '${ctx.amountStr} gone. Did it bring you joy? Did it, ${ctx.name}?',
          'Expense recorded: ${ctx.amountStr}. Future You has been notified.',
        ],
    };

    if (ctx.intensity == RoastIntensity.nuclear || ctx.intensity == RoastIntensity.unhinged) {
      return base + _expenseEnglishHeavy(ctx, key);
    }
    return base;
  }

  List<String> _expenseEnglishHeavy(RoastContext ctx, String key) => [
    '${ctx.name}, ${ctx.amountStr}?! At this rate you\'re not building wealth, you\'re building a monument to your impulses.',
    'FINANCIAL CRIME COMMITTED: ${ctx.amountStr}. Authorities (your budget) have been notified.',
    '${ctx.amountStr}. Somewhere a spreadsheet is sobbing. That spreadsheet is your retirement.',
  ];

  List<String> _expenseFilipino(RoastContext ctx, String key) {
    final base = switch (key) {
      'food_delivery' => [
          '${ctx.name}, ${ctx.amountStr} para sa food delivery. Talagang hindi mo kayang lutuin ang sarili mong pagkain?',
          'Nanaman delivery. ${ctx.amountStr}. Ang kusina mo ba ay dekorasyon lang?',
          '${ctx.amountStr} para may magdala ng pagkain sayo. Ipinagmamalaki mo ba ito?',
        ],
      'groceries' => [
          'Nag-groceries ka ng ${ctx.amountStr}. Siguradong mabulok ang kalahati niyan.',
          '${ctx.name}, ${ctx.amountStr} sa groceries. Matanda ka na para hindi pa alam kung paano magluto.',
          'Grocery haul: ${ctx.amountStr}. Tatawag ka na naman ng delivery bukas, sigurado ako.',
        ],
      'books' => [
          '${ctx.name}, ${ctx.amountStr} sa libro na hindi mo mababasa.',
          'Libro ulit? ${ctx.amountStr}. Ang magandang intensyon ay hindi nagbabayad ng bayarin.',
          '${ctx.amountStr} sa libro. Ang dami mong ibibigay sa sarili mo kundi pera.',
        ],
      _ => [
          '${ctx.name} gumastos ng ${ctx.amountStr}. Nairehistro na ang krimen.',
          '${ctx.amountStr} wala na. Kumusta ang damdamin mo ngayon, ${ctx.name}?',
          'Naitala: ${ctx.amountStr}. Ang hinaharap mo ay nag-angat ng kilay.',
        ],
    };

    if (ctx.intensity == RoastIntensity.nuclear || ctx.intensity == RoastIntensity.unhinged) {
      return base + [
        '${ctx.name}! ${ctx.amountStr}?! Paano ka mabubuhay pagretiro mo?',
        'KRIMEN SA PANANALAPI: ${ctx.amountStr}. Ang budget mo ay tumatangis.',
        '${ctx.amountStr}. Sige, ituloy mo ang iyong kapahamakan.',
      ];
    }
    return base;
  }

  List<String> _expenseTaglish(RoastContext ctx, String key) {
    final base = switch (key) {
      'food_delivery' => [
          '${ctx.name}, ${ctx.amountStr} sa food delivery ulit. Wala ka na bang pride?',
          'Delivery charge na naman. ${ctx.amountStr}. Ang kitchen mo ay para sa aesthetic lang pala.',
          '${ctx.amountStr} para may magdala ng pagkain. At hindi mo naisip i-cancel? Classic ${ctx.name}.',
        ],
      'groceries' => [
          '${ctx.name} nag-grocery ng ${ctx.amountStr}. Bold move considering hindi ka marunong magluto.',
          '${ctx.amountStr} sa grocery. Fifty-fifty na mabulok yan bago mo pa ma-kain.',
          'Groceries: ${ctx.amountStr}. Sana naman this time matatapos mo yung gulay bago maging museum piece.',
        ],
      'books' => [
          '${ctx.name}, ${ctx.amountStr} sa libro. The TBR pile grows. The budget cries.',
          'Book purchase detected: ${ctx.amountStr}. How many unread books do you own now, ${ctx.name}?',
          '${ctx.amountStr} for a book. Sana mabasa mo naman ito, unlike the others.',
        ],
      'luho' => [
          '${ctx.name}, ${ctx.amountStr} sa luho. Deserve mo raw? Your savings disagrees.',
          'Luho mode activated: ${ctx.amountStr}. Swak naman kung may pera ka.',
          '${ctx.amountStr} na luho. Walang judgment. Maraming judgment.',
        ],
      'transport' => [
          '${ctx.name}, ${ctx.amountStr} sa transport. Baka mas mura pa mag-live sa opisina.',
          'Transport expense: ${ctx.amountStr}. Ang layo ng trabaho o ang layo ng budget mo?',
          '${ctx.amountStr} para makarating somewhere. Hope it was worth it, ${ctx.name}.',
        ],
      'bad_decisions' => [
          '${ctx.name} mismo ang nag-label nito na bad decision. ${ctx.amountStr}. Self-aware ka at least.',
          '${ctx.amountStr} sa bad decisions. Respeto sa honesty, kahit wala sa budget.',
          'Sinabi mong bad decision ka, ${ctx.name}. Recorded: ${ctx.amountStr}. At least totoo ka.',
        ],
      _ => [
          '${ctx.name} nag-spend ng ${ctx.amountStr}. Naka-log na sa Hall of Financial Crimes.',
          '${ctx.amountStr} na wala na. Kumusta yung pakiramdam, ${ctx.name}?',
          'Expense logged: ${ctx.amountStr}. Your future self is already judging.',
        ],
    };

    if (ctx.intensity == RoastIntensity.nuclear || ctx.intensity == RoastIntensity.unhinged) {
      return base + [
        '${ctx.name}, ${ctx.amountStr}?! Are we building wealth or a monument to poor choices?',
        'FINANCIAL CRIME ALERT: ${ctx.amountStr} missing. Last seen: your account. Suspect: you.',
        '${ctx.amountStr}. Somewhere a retirement fund weeps. That retirement fund is yours, ${ctx.name}.',
      ];
    }
    return base;
  }

  List<String> _overspendTemplates(RoastContext ctx) {
    final base = switch (ctx.language) {
      RoastLanguage.english => [
        '${ctx.name}, you just blew past your budget. The plan was just a suggestion to you, wasn\'t it?',
        'Budget exceeded. The spreadsheet is in mourning. ${ctx.name}, explain yourself.',
        'You went over budget. Not surprising. Disappointing, but not surprising.',
      ],
      RoastLanguage.filipino => [
        '${ctx.name}, nilampasan mo na ang budget. Simbolo ka ng kalayaan sa fiscal responsibility.',
        'Over budget na. Ang plano ay hindi talaga para sundin, ano? Para sa ${ctx.name}.',
        'Nilampasan ang budget. Hindi nakakagulat. Nakakalungkot, pero hindi nakakagulat.',
      ],
      RoastLanguage.taglish => [
        '${ctx.name}, over budget ka na. The budget was a suggestion lang pala sayo, ano?',
        'Budget exceeded. The spreadsheet is devastated. ${ctx.name}, explain.',
        'Nilampasan mo ang budget. Hindi nakakagulat pero nakakalungkot pa rin.',
      ],
    };

    if (ctx.intensity == RoastIntensity.nuclear || ctx.intensity == RoastIntensity.unhinged) {
      final extra = switch (ctx.language) {
        RoastLanguage.english => '${ctx.name}, the AUDACITY. You didn\'t just miss the budget — you ignored it, stepped over it, and kept walking.',
        RoastLanguage.filipino => '${ctx.name}, KAKAIBANG TAPANG. Hindi lang nilampasan ang budget — pinabayaan, trinato bilang dekorasyon.',
        RoastLanguage.taglish => '${ctx.name}, the absolute audacity. You didn\'t miss the budget — you ghosted it completely.',
      };
      return base + [extra];
    }
    return base;
  }

  List<String> _savingsTemplates(RoastContext ctx) => switch (ctx.language) {
    RoastLanguage.english => [
      '${ctx.name} added to savings. Uncharacteristically responsible of you.',
      'Savings updated. Future You just exhaled. Don\'t make it weird.',
      'Money saved. Are you okay? This is not your usual behavior.',
    ],
    RoastLanguage.filipino => [
      '${ctx.name} nag-ipon. Bihirang-bihira. Sana ganito ka lagi.',
      'Naitaas ang ipon. Ang kinabukasan mong self ay halos lumuha sa tuwa.',
      'Nakatipid ka. Sigurado ka bang ikaw ito at hindi ang ibang tao?',
    ],
    RoastLanguage.taglish => [
      '${ctx.name} saved money. Is this character development?',
      'Savings added. Future You is cautiously optimistic.',
      'Nag-ipon ka. Unusual. But we love to see it, ${ctx.name}.',
    ],
  };

  List<String> _withdrawalTemplates(RoastContext ctx) {
    final base = switch (ctx.language) {
      RoastLanguage.english => [
        '${ctx.name}, you withdrew from savings. The emergency was... what exactly?',
        'Savings withdrawal detected. The piggy bank did not consent.',
        'You raided the savings. Again. ${ctx.name}, this is a pattern.',
      ],
      RoastLanguage.filipino => [
        '${ctx.name}, nag-withdraw ka sa ipon. Ano ba talaga ang emergency?',
        'Withdrawal detected. Ang ipon ay binasag. Para sa ano?',
        'Kinuha mo ang ipon. ${ctx.name}, ano na naman ito?',
      ],
      RoastLanguage.taglish => [
        '${ctx.name}, nag-withdraw ka sa savings. Ano yung "emergency" this time?',
        'Savings withdrawal logged. Ang ipon ay hindi consent dito.',
        'Kinuha yung savings. Ulit. ${ctx.name}, this is becoming a thing.',
      ],
    };

    if (ctx.intensity == RoastIntensity.nuclear || ctx.intensity == RoastIntensity.unhinged) {
      final extra = switch (ctx.language) {
        RoastLanguage.english => '${ctx.name} WITHDREW FROM SAVINGS. This is a cry for help and also a financial red flag.',
        RoastLanguage.filipino => '${ctx.name} KUMUHA NG IPON. Ito ay financial red flag at emergency na kailangan ng tulong.',
        RoastLanguage.taglish => '${ctx.name} WITHDREW FROM SAVINGS. The FAFO score just went brrrr.',
      };
      return base + [extra];
    }
    return base;
  }

  List<String> _largePurchaseTemplates(RoastContext ctx) => switch (ctx.language) {
    RoastLanguage.english => [
      '${ctx.name}, that\'s ${ctx.amountStr}. Big purchase energy. Hope it was worth it.',
      'Large purchase detected: ${ctx.amountStr}. Your account is in pain but your happiness is temporary.',
      '${ctx.amountStr}. That\'s a lot. Hoping this was planned and not a mood.',
    ],
    RoastLanguage.filipino => [
      '${ctx.name}, ${ctx.amountStr} yun. Malaking bilhin. Sana naman naisip mo ito ng matagal.',
      'Malaking gastos detected: ${ctx.amountStr}. Ang account mo ay nagdurusa.',
      '${ctx.amountStr}. Maraming pera yan. Sana alam mo ang ginagawa mo.',
    ],
    RoastLanguage.taglish => [
      '${ctx.name}, ${ctx.amountStr}? Big purchase energy. Sana planned ito at hindi impulse.',
      'Large purchase: ${ctx.amountStr}. Ang account mo is shaking.',
      '${ctx.amountStr}. That\'s substantial. Sana naman nag-isip ka muna, ${ctx.name}.',
    ],
  };

  List<String> _monthlyReportTemplates(RoastContext ctx, int fafoScore) {
    final scoreLevel = switch (fafoScore) {
      <= 20 => 'monk',
      <= 40 => 'functional',
      <= 60 => 'questionable',
      <= 80 => 'menace',
      _ => 'goblin',
    };

    return switch (ctx.language) {
      RoastLanguage.english => switch (scoreLevel) {
          'monk' => [
              '${ctx.name}, FAFO Score: $fafoScore. You are suspiciously responsible. We\'re watching you.',
              'Monthly report: almost no financial crimes. ${ctx.name}, are you okay? This is unusual.',
            ],
          'functional' => [
              '${ctx.name}, FAFO Score: $fafoScore. Functioning adult behavior. Keep this up.',
              'You mostly stayed in budget this month. ${ctx.name}, this is what we call "growth."',
            ],
          'questionable' => [
              '${ctx.name}, FAFO Score: $fafoScore. We need to talk about your financial choices.',
              'Monthly verdict: Questionable. ${ctx.name}, you tried. Sort of.',
            ],
          'menace' => [
              '${ctx.name}, FAFO Score: $fafoScore. Financial Menace. The budget was decorative to you.',
              'This month was a crime scene, ${ctx.name}. FAFO Score: $fafoScore. We have evidence.',
            ],
          _ => [
              '${ctx.name}, FAFO Score: $fafoScore. Absolute Goblin energy. Unmatched. Concerning.',
              'Monthly report: ${ctx.name}, you are a cautionary tale. FAFO Score: $fafoScore. Incredible.',
            ],
        },
      RoastLanguage.filipino => switch (scoreLevel) {
          'monk' => [
              '${ctx.name}, FAFO Score: $fafoScore. Kahanga-hangang responsable ka. Nagdududa kami.',
              'Monthly report: wala halos financial crimes. ${ctx.name}, okay ka ba?',
            ],
          'functional' => [
              '${ctx.name}, FAFO Score: $fafoScore. Gumawa kang maayos. Ituloy mo ito.',
              'Mostly nasa budget ka ngayong buwan. ${ctx.name}, ito ay tinatawag na pag-unlad.',
            ],
          'questionable' => [
              '${ctx.name}, FAFO Score: $fafoScore. Kailangan nating pag-usapan ang iyong mga desisyon.',
              'Monthly verdict: Kaduda-duda. ${ctx.name}, nag-try ka naman. Konti.',
            ],
          'menace' => [
              '${ctx.name}, FAFO Score: $fafoScore. Financial Menace. Dekorasyon lang ang budget sayo.',
              'Crime scene ngayong buwan, ${ctx.name}. FAFO Score: $fafoScore. May katibayan kami.',
            ],
          _ => [
              '${ctx.name}, FAFO Score: $fafoScore. Goblin Energy. Walang katulad. Nakakatakot.',
              'Monthly report: ${ctx.name}, ikaw ay babala sa iba. FAFO Score: $fafoScore.',
            ],
        },
      RoastLanguage.taglish => switch (scoreLevel) {
          'monk' => [
              '${ctx.name}, FAFO Score: $fafoScore. Suspiciously responsible ka. Are you okay?',
              'Monthly report: halos walang financial crimes. ${ctx.name}, this is new.',
            ],
          'functional' => [
              '${ctx.name}, FAFO Score: $fafoScore. Functioning adult detected. Keep it up.',
              'Mostly nasa budget ka this month. ${ctx.name}, that\'s character development.',
            ],
          'questionable' => [
              '${ctx.name}, FAFO Score: $fafoScore. We need to talk about your choices this month.',
              'Monthly verdict: Questionable. ${ctx.name}, you tried. Konti.',
            ],
          'menace' => [
              '${ctx.name}, FAFO Score: $fafoScore. Financial Menace. The budget was just aesthetic.',
              'This month was a crime scene, ${ctx.name}. FAFO Score: $fafoScore. Documented na.',
            ],
          _ => [
              '${ctx.name}, FAFO Score: $fafoScore. Absolute Goblin Energy. Nakakamangha at nakakatakot.',
              'Monthly report: ${ctx.name}, you are a cautionary tale. FAFO Score: $fafoScore.',
            ],
        },
    };
  }
}

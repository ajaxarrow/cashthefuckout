import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';

import '../models/roast_template.dart';

// Expenses
import 'expenses/english.dart';
import 'expenses/taglish.dart';
import 'expenses/bisaglish.dart';

// Overspend
import 'overspend/english.dart' as overspend_en;
import 'overspend/taglish.dart' as overspend_tl;
import 'overspend/bisaglish.dart' as overspend_bs;

// Savings
import 'savings/english.dart' as savings_en;
import 'savings/taglish.dart' as savings_tl;
import 'savings/bisaglish.dart' as savings_bs;

// Withdrawal
import 'withdrawal/english.dart' as withdrawal_en;
import 'withdrawal/taglish.dart' as withdrawal_tl;
import 'withdrawal/bisaglish.dart' as withdrawal_bs;

// Large Purchase
import 'large_purchase/english.dart' as large_en;
import 'large_purchase/taglish.dart' as large_tl;
import 'large_purchase/bisaglish.dart' as large_bs;

// Monthly Report
import 'monthly_report/english.dart' as report_en;
import 'monthly_report/taglish.dart' as report_tl;
import 'monthly_report/bisaglish.dart' as report_bs;

// Merchant Shame
import 'merchant_shame/english.dart' as merchant_en;
import 'merchant_shame/taglish.dart' as merchant_tl;
import 'merchant_shame/bisaglish.dart' as merchant_bs;

// Guilt Trip
import 'guilt_trip/english.dart' as guilt_en;
import 'guilt_trip/taglish.dart' as guilt_tl;
import 'guilt_trip/bisaglish.dart' as guilt_bs;

class RoastTemplates {
  static List<RoastTemplate> getAll() {
    return [
      // Expenses
      ...ExpenseEnglishTemplates.templates,
      ...ExpenseTaglishTemplates.templates,
      ...ExpenseBisaglishTemplates.templates,
      // Overspend
      ...overspend_en.OverspendEnglishTemplates.templates,
      ...overspend_tl.OverspendTaglishTemplates.templates,
      ...overspend_bs.OverspendBisaglishTemplates.templates,
      // Savings
      ...savings_en.SavingsEnglishTemplates.templates,
      ...savings_tl.SavingsTaglishTemplates.templates,
      ...savings_bs.SavingsBisaglishTemplates.templates,
      // Withdrawal
      ...withdrawal_en.WithdrawalEnglishTemplates.templates,
      ...withdrawal_tl.WithdrawalTaglishTemplates.templates,
      ...withdrawal_bs.WithdrawalBisaglishTemplates.templates,
      // Large Purchase
      ...large_en.LargePurchaseEnglishTemplates.templates,
      ...large_tl.LargePurchaseTaglishTemplates.templates,
      ...large_bs.LargePurchaseBisaglishTemplates.templates,
      // Monthly Report
      ...report_en.MonthlyReportEnglishTemplates.templates,
      ...report_tl.MonthlyReportTaglishTemplates.templates,
      ...report_bs.MonthlyReportBisaglishTemplates.templates,
      // Merchant Shame
      ...merchant_en.MerchantShameEnglishTemplates.templates,
      ...merchant_tl.MerchantShameTaglishTemplates.templates,
      ...merchant_bs.MerchantShameBisaglishTemplates.templates,
      // Guilt Trip
      ...guilt_en.GuiltTripEnglishTemplates.templates,
      ...guilt_tl.GuiltTripTaglishTemplates.templates,
      ...guilt_bs.GuiltTripBisaglishTemplates.templates,
    ];
  }

  static List<RoastTemplate> getByLanguage(String language) {
    return getAll().where((t) => t.language == language).toList();
  }

  static List<RoastTemplate> getByCategory(String category) {
    return getAll().where((t) => t.category == category).toList();
  }

  static List<RoastTemplate> getByCategoryAndLanguage(String category, String language) {
    return getAll().where((t) => t.category == category && t.language == language).toList();
  }

  static String? getText(RoastLanguage language) {
    final lang = language.name;
    final matches = getAll().where((t) => t.language == lang).toList()..shuffle();
    return matches.isEmpty ? null : matches.first.text;
  }

  static String? getTextByTone(RoastIntensity intensity) {
    final tone = intensity.name;
    final matches = getAll()
        .where((t) => t.intensities.isEmpty || t.intensities.contains(tone))
        .toList()..shuffle();
    return matches.isEmpty ? null : matches.first.text;
  }

  static String? getDynamicText(RoastLanguage language, RoastIntensity intensity) {
    final lang = language.name;
    final tone = intensity.name;
    final matches = getAll()
        .where((t) =>
            t.language == lang &&
            (t.intensities.isEmpty || t.intensities.contains(tone)))
        .toList()..shuffle();
    return matches.isEmpty ? null : matches.first.text;
  }
}

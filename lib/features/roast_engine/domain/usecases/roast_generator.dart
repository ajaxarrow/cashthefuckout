import 'package:cashthefuckout/features/onboarding/domain/entities/user_settings.dart';
import 'package:cashthefuckout/features/roast_engine/domain/entities/roast_context.dart';
import 'package:cashthefuckout/features/roast_engine/data/repositories/roast_template_repository.dart';

class RoastGenerator {
  const RoastGenerator();

  /// Same as [forExpense] but the template choice is seeded by [expenseId],
  /// so the same expense always gets the same roast across rebuilds.
  String forExpenseStable(RoastContext ctx, String expenseId) {
    final key = _categoryKey(ctx.categoryName);
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    var templates = RoastTemplateRepository.getTemplatesForCategoryKey('expense', key, languageStr);
    templates = RoastTemplateRepository.filterByIntensity(templates, intensityStr);
    final template = RoastTemplateRepository.pickTemplateSeeded(templates, expenseId.hashCode);
    return _substituteVariables(template, ctx);
  }

  String forExpense(RoastContext ctx) {
    final key = _categoryKey(ctx.categoryName);
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'expense',
      key,
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forOverspend(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'overspend',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forSavings(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'savings',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forSavingsWithdrawal(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'withdrawal',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forLargePurchase(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'large_purchase',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forGuiltTrip(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'guilt_trip',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forMerchantRepeat(RoastContext ctx) {
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'merchant_shame',
      '',
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx);
  }

  String forMonthlyReport(RoastContext ctx, {required int fafoScore}) {
    final scoreLevel = _fafoScoreLevel(fafoScore);
    final languageStr = _languageString(ctx.language);
    final intensityStr = _intensityString(ctx.intensity);
    final template = RoastTemplateRepository.getAndShuffleTemplate(
      'monthly_report',
      scoreLevel,
      languageStr,
      intensityStr,
    );
    return _substituteVariables(template, ctx, fafoScore: fafoScore);
  }

  static String _categoryKey(String categoryName) {
    final lower = categoryName.toLowerCase();
    if (lower.contains('food delivery') || lower.contains('delivery')) return 'food_delivery';
    if (lower.contains('groceries') || lower.contains('grocery')) return 'groceries';
    if (lower.contains('book')) return 'books';
    if (lower.contains('savings')) return 'savings';
    if (lower.contains('luho') || lower.contains('luxury')) return 'luho';
    if (lower.contains('transport')) return 'transport';
    if (lower.contains('investment')) return 'investment';
    if (lower.contains('online shopping') || lower.contains('shopping')) return 'online_shopping';
    if (lower.contains('bad decision')) return 'bad_decisions';
    return 'general';
  }

  static String _languageString(RoastLanguage language) => switch (language) {
    RoastLanguage.english => 'english',
    RoastLanguage.taglish => 'taglish',
    RoastLanguage.bisaglish => 'bisaglish',
  };

  static String _intensityString(RoastIntensity intensity) => switch (intensity) {
    RoastIntensity.gentle => 'gentle',
    RoastIntensity.judgmental => 'judgmental',
    RoastIntensity.unhinged => 'unhinged',
    RoastIntensity.nuclear => 'nuclear',
  };

  static String _fafoScoreLevel(int score) => switch (score) {
    <= 20 => 'monk',
    <= 40 => 'functional',
    <= 60 => 'questionable',
    <= 80 => 'menace',
    _ => 'goblin',
  };

  static String _substituteVariables(String template, RoastContext ctx, {int? fafoScore}) {
    var result = template;
    result = result.replaceAll('\${name}', ctx.name);
    result = result.replaceAll('\${amount}', ctx.amountStr);
    result = result.replaceAll('\${category}', ctx.categoryName);
    if (fafoScore != null) {
      result = result.replaceAll('\${score}', fafoScore.toString());
    }
    result = result.replaceAll('\${merchant}', ctx.merchant ?? 'that place');
    result = result.replaceAll('\${count}', ctx.repeatCount.toString());
    return result;
  }
}

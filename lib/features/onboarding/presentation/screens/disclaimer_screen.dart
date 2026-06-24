import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/core/widgets/brutalist_card.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class DisclaimerScreen extends StatelessWidget {
  const DisclaimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              LocalizedText(
                'BEFORE WE GO\nANY FURTHER.',
                bisaglish: 'OY TAYMSA, BAG-O NATO\nNI IPADAYON ',
                taglish: 'OOPS, BAGO NATIN TO IPAGPATULOY',
                style: t.displaySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Container(width: 80, height: 5, color: AppColors.primary),
              const SizedBox(height: 32),

              const _DisclaimerBlock(
                'This app will call you broke. Loudly.',
                'It doesn\'t have a gentle mode that actually means anything. '
                    'Setting it to "gentle" just makes us whisper. It\'s still judgment.',
              ),
              const SizedBox(height: 12),

              const _DisclaimerBlock(
                'It uses profanity. On purpose.',
                'If that bothers you, this might not be the app for you. '
                    'The delete button is right there. No hard feelings. '
                    'Well, maybe a little.',
              ),
              const SizedBox(height: 12),

              const _DisclaimerBlock(
                'It will notice your bad decisions.',
                'That food delivery at 2am. The third pair of shoes this month. '
                    'The subscription you forgot about. It sees everything. '
                    'And it will absolutely bring it up.',
              ),
              const SizedBox(height: 12),

              const _DisclaimerBlock(
                'This is not therapy.',
                'It\'s not a savings advisor. It\'s not a life coach. '
                    'It\'s an angry mirror that shows you exactly what you\'re doing '
                    'with your money and refuses to sugarcoat it.',
              ),
              const SizedBox(height: 24),

              BrutalistCard(
                backgroundColor: AppColors.primary,
                borderColor: AppColors.primary,
                child: LocalizedText(
                  'BY CONTINUING YOU ACCEPT THAT THIS APP WILL BE MEAN TO YOU. ON PURPOSE.',
                  style: t.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                    height: 1.3,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/walkthrough'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.dark,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: LocalizedText(
                    'I CAN HANDLE IT. LET\'S GO.',
                    style: t.titleLarge?.copyWith(
                      color: AppColors.dark,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Center(
                child: LocalizedText(
                  'or delete the app right now. it\'s fine. we expected this.',
                  style: t.bodySmall?.copyWith(color: Colors.white24, letterSpacing: 0.5),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _DisclaimerBlock extends StatelessWidget {
  final String title;
  final String? titleTaglish;
  final String? titleBisaglish;
  final String body;
  final String? bodyTaglish;
  final String? bodyBisaglish;

  const _DisclaimerBlock(
    this.title,
    this.body, {
    this.titleTaglish,
    this.titleBisaglish,
    this.bodyTaglish,
    this.bodyBisaglish,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return BrutalistCard(
      backgroundColor: const Color(0xFF1A1A1A),
      borderColor: const Color(0xFF333333),
      accentColor: AppColors.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LocalizedText(
            title,
            taglish: titleTaglish,
            bisaglish: titleBisaglish,
            style: t.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 6),
          LocalizedText(
            body,
            taglish: bodyTaglish,
            bisaglish: bodyBisaglish,
            style: t.bodyMedium?.copyWith(color: Colors.white60, height: 1.5),
          ),
        ],
      ),
    );
  }
}

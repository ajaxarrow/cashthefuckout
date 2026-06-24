import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cashthefuckout/core/theme/app_colors.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/core/utils/localized_text.dart';

class WalkthroughScreen extends ConsumerStatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  ConsumerState<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends ConsumerState<WalkthroughScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final repo = ref.read(settingsRepositoryProvider);
    final current = await repo.load();
    await repo.save(current.copyWith(hasSeenTour: true));
    if (mounted) context.go('/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    final slides = _buildSlides();

    return Scaffold(
      backgroundColor: AppColors.dark,
      appBar: AppBar(
        backgroundColor: AppColors.dark,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: _finish,
            child: LocalizedText(
              'SKIP',
              style: TextStyle(
                color: Colors.white38,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: slides.length,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (_, i) => slides[i],
            ),
          ),
          _DotIndicator(count: slides.length, current: _currentPage),
          const SizedBox(height: 32),
          if (_currentPage == slides.length - 1)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _finish,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.secondary,
                    foregroundColor: AppColors.dark,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: LocalizedText(
                    'LET\'S GO',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.dark,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                  ),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                  child: LocalizedText(
                    'NEXT →',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildSlides() {
    return [
      _WalkthroughSlide(
        step: '01',
        title: 'WELCOME TO\nCASHTHEFUCKOUT',
        body: 'This app will not make you feel better about your choices. '
            'It will just force you to look at them. '
            'No sugar-coating. No gentle mode. No participation trophy. '
            'Ready? Too bad. Let\'s go.',
        accent: AppColors.primary,
        icon: Icons.warning_amber_rounded,
      ),
      _WalkthroughSlide(
        step: '02',
        title: 'ACCOUNTS &\nPHYSICAL WALLET',
        body: 'Add all your bank accounts — even the sad one with ₱200. '
            'A Physical Wallet account is already built in for your cash. '
            'When you record a withdrawal, the app automatically moves that amount to your wallet. '
            'Every peso is tracked. No exceptions.',
        accent: AppColors.secondary,
        icon: Icons.account_balance_wallet,
      ),
      _WalkthroughSlide(
        step: '03',
        title: 'CATEGORIES\n& INCOME',
        body: 'Spending categories and income sources are fully yours to manage — '
            'add, rename, or delete any of them. '
            'Only the system ones (Withdrawal, Transaction Fee) are locked. '
            'Set up your budget periods next: pick a cycle, allocate income to accounts, '
            'and set spending targets per category. You will blow through them. Be honest.',
        accent: AppColors.primary,
        icon: Icons.tune,
      ),
      const _WalkthroughSlide(
        step: '04',
        title: 'LOG\nEVERYTHING',
        body: 'Every expense gets logged. Every. Single. One. '
            'Tap + to record a crime, pick a category, enter the amount. '
            'Moving money between accounts? Use Fund Transfer — '
            'you can also log the bank fee right there as a separate expense. '
            'The app sees all your moves.',
        accent: Color(0xFFFF8C00),
        icon: Icons.receipt_long,
      ),
      _WalkthroughSlide(
        step: '05',
        title: 'FINANCIAL\nARSENAL',
        body: 'The home dashboard is your command center. '
            'Utang Tracker: log what you owe AND what others owe you. '
            'Goals: set savings targets and watch your progress. '
            'Investments: track your portfolio value and gains. '
            'Wanted Posters: your biggest financial crimes on display.',
        accent: AppColors.success,
        icon: Icons.rocket_launch,
      ),
      _WalkthroughSlide(
        step: '06',
        title: 'THE FAFO\nPRINCIPLE',
        body: 'Fuck Around and Find Out. That\'s the whole app. '
            'Your FAFO score shows how recklessly you\'re spending vs your budget. '
            'At the end of each period, you get a full report: score breakdown, '
            'verdict roast, burn rate, days-until-broke, and your financial personality profile. '
            'The goal is to keep the score low. Good luck with that.',
        accent: AppColors.secondary,
        icon: Icons.psychology,
      ),
    ];
  }
}

class _WalkthroughSlide extends StatelessWidget {
  final String step;
  final String title;
  final String body;
  final Color accent;
  final IconData icon;

  const _WalkthroughSlide({
    required this.step,
    required this.title,
    required this.body,
    required this.accent,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step,
            style: t.displayLarge?.copyWith(
              color: accent.withValues(alpha: 0.2),
              fontWeight: FontWeight.w900,
              height: 0.9,
              fontSize: 80,
            ),
          ),
          const SizedBox(height: 8),
          Icon(icon, color: accent, size: 40),
          const SizedBox(height: 16),
          Text(
            title,
            style: t.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: -1,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 4),
          Container(width: 60, height: 4, color: accent),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF333333), width: 2),
              color: const Color(0xFF1A1A1A),
            ),
            child: Text(
              body,
              style: t.bodyLarge?.copyWith(
                color: Colors.white70,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DotIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _DotIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (i) => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: i == current ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: i == current ? AppColors.primary : Colors.white24,
          ),
        ),
      ),
    );
  }
}

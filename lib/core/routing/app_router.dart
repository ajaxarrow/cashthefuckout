import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:cashthefuckout/features/onboarding/presentation/providers/settings_provider.dart';
import 'package:cashthefuckout/features/onboarding/presentation/screens/onboarding_screen.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  final settings = ref.watch(settingsProvider);
  return GoRouter(
    initialLocation: '/onboarding',
    redirect: (context, state) {
      if (settings.isLoading) return null;
      final hasName = settings.valueOrNull?.userName != null;
      if (state.matchedLocation == '/onboarding' && hasName) return '/dashboard';
      if (state.matchedLocation != '/onboarding' && !hasName) return '/onboarding';
      return null;
    },
    routes: [
      GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: '/dashboard',  builder: (_, __) => const Scaffold(body: Center(child: Text('Dashboard — coming soon')))),
    ],
  );
}

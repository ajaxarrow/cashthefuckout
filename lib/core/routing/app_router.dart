import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) => GoRouter(
      initialLocation: '/onboarding',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (_, __) => const Scaffold(
            body: Center(child: Text('Onboarding')),
          ),
        ),
        GoRoute(
          path: '/dashboard',
          builder: (_, __) => const Scaffold(
            body: Center(child: Text('Dashboard')),
          ),
        ),
      ],
    );

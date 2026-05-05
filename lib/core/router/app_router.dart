import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/auth_repository.dart';
import '../../features/auth/login_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/onboarding/onboarding_repository.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../app_config.dart';

class AppRouter {
  AppRouter({
    required this.config,
    required this.authRepository,
    required this.onboardingRepository,
  });

  final AppConfig config;
  final AuthRepository authRepository;
  final OnboardingRepository onboardingRepository;

  late final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => AppGate(
          config: config,
          authRepository: authRepository,
          onboardingRepository: onboardingRepository,
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => LoginScreen(config: config),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => DashboardScreen(config: config),
      ),
      GoRoute(
        path: '/onboarding/:userId',
        builder: (context, state) => OnboardingScreen(
          config: config,
          userId: state.pathParameters['userId']!,
        ),
      ),
    ],
  );
}

class AppGate extends StatefulWidget {
  const AppGate({
    super.key,
    required this.config,
    required this.authRepository,
    required this.onboardingRepository,
  });

  final AppConfig config;
  final AuthRepository authRepository;
  final OnboardingRepository onboardingRepository;

  @override
  State<AppGate> createState() => _AppGateState();
}

class _AppGateState extends State<AppGate> {
  late final Stream _authStream;

  @override
  void initState() {
    super.initState();
    _authStream = widget.authRepository.authStateChanges;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authStream,
      initialData: null,
      builder: (context, snapshot) {
        return FutureBuilder<_GateTarget>(
          future: _resolveTarget(),
          builder: (context, gateSnapshot) {
            if (!gateSnapshot.hasData) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }

            final target = gateSnapshot.data!;

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              final location = GoRouterState.of(context).matchedLocation;
              if (location != target.route) {
                context.go(target.route);
              }
            });

            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        );
      },
    );
  }

  Future<_GateTarget> _resolveTarget() async {
    final session = widget.authRepository.currentSession;
    if (session == null) {
      return const _GateTarget('/login');
    }

    final userId = session.user.id;
    final isComplete = await widget.onboardingRepository.isComplete(userId);
    if (isComplete) {
      return const _GateTarget('/dashboard');
    }

    return _GateTarget('/onboarding/$userId');
  }
}

class _GateTarget {
  const _GateTarget(this.route);

  final String route;
}

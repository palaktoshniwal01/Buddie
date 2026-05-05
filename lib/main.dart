import 'package:flutter/material.dart';

import 'core/app_config.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/auth_repository.dart';
import 'features/onboarding/onboarding_repository.dart';
import 'services/env_service.dart';
import 'services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvService.load();
  await SupabaseService.initialize();
  runApp(const BuddieApp());
}

class BuddieApp extends StatelessWidget {
  const BuddieApp({super.key});

  @override
  Widget build(BuildContext context) {
    const config = AppConfig.defaults;
    final appRouter = AppRouter(
      config: config,
      authRepository: AuthRepository(),
      onboardingRepository: OnboardingRepository(),
    );

    return MaterialApp.router(
      title: config.appName,
      debugShowCheckedModeBanner: false,
      theme: BuddieTheme.light(),
      darkTheme: BuddieTheme.dark(),
      routerConfig: appRouter.router,
    );
  }
}

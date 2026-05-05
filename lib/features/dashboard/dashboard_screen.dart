import 'package:flutter/material.dart';

import '../../core/app_config.dart';
import '../../services/env_service.dart';
import '../auth/auth_repository.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.config});

  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(config.appName),
        actions: [
          IconButton(
            onPressed: authRepository.signOut,
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add_task_rounded),
        label: const Text('Add task'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            config.microcopy['dashboard_whats_next'] ?? "What's next?",
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          const _DashboardCard(
            title: 'Today timeline',
            body: 'Your planned timeline will appear here once tasks and calendar sync are wired.',
          ),
          const SizedBox(height: 12),
          const _DashboardCard(
            title: 'Current task',
            body: 'Focused task card with progress, checkpoints, and a gentle nudge.',
          ),
          const SizedBox(height: 12),
          const _DashboardCard(
            title: 'Next task',
            body: 'Shows what comes next so the day feels easier to start.',
          ),
          const SizedBox(height: 12),
          const _DashboardCard(
            title: 'Quick actions',
            body: 'Voice input, calendar sync status, mood check, and weekly reflection shortcuts.',
          ),
          const SizedBox(height: 12),
          _SetupCard(
            title: 'OpenAI task breakdown',
            isReady: EnvService.hasOpenAiConfig,
            setupHint: 'Add OPENAI_API_KEY in env.local',
          ),
          const SizedBox(height: 12),
          _SetupCard(
            title: 'Firebase notifications',
            isReady: EnvService.hasFirebaseConfig,
            setupHint:
                'Add FIREBASE_WEB_API_KEY, FIREBASE_PROJECT_ID, FIREBASE_MESSAGING_SENDER_ID, FIREBASE_APP_ID',
          ),
          const SizedBox(height: 12),
          _SetupCard(
            title: 'Google login + Calendar OAuth',
            isReady: EnvService.hasGoogleOAuthConfig,
            setupHint:
                'Add GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET, GOOGLE_REDIRECT_URI',
          ),
          const SizedBox(height: 16),
          Text(
            config.microcopy['need_more_time'] ?? 'Need more time?',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(config.microcopy['lets_adjust'] ?? "Let's adjust this."),
        ],
      ),
    );
  }
}

class _SetupCard extends StatelessWidget {
  const _SetupCard({
    required this.title,
    required this.isReady,
    required this.setupHint,
  });

  final String title;
  final bool isReady;
  final String setupHint;

  @override
  Widget build(BuildContext context) {
    final status = isReady ? 'Ready' : 'Setup required';
    final color = isReady
        ? Colors.green.shade700
        : Theme.of(context).colorScheme.tertiary;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              status,
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: color, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            if (!isReady) Text(setupHint),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  const _DashboardCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(body),
          ],
        ),
      ),
    );
  }
}

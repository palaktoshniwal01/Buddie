# Buddie

Buddie is a production-oriented MVP scaffold for an adaptive AI planner focused on practical productivity support. It is designed for general users and neurodivergent-friendly planning, without medical or diagnostic claims.

## Tech Stack

- Flutter (Android + Desktop)
- Supabase (Auth + Postgres + RLS)
- Google Calendar API
- Firebase Cloud Messaging
- OpenAI API

## Repository-First Development

GitHub is the source of truth for this project. Local machines and IDEs are treated as execution environments only.

## Current Scaffold Includes

- Secure git baseline with secret-safe `.gitignore`
- `env.local.example` for required configuration
- Core app identity config in `lib/core/app_config.dart`
- Minimal Flutter entrypoint in `lib/main.dart`
- Detailed setup guide in `docs/setup.md`

## Quick Start

1. Copy `env.local.example` to `env.local` and fill values.
2. Install Flutter SDK and verify with `flutter --version`.
3. Run:
   - `flutter pub get`
   - `flutter run --dart-define-from-file=env.local`

## Security Notes

Never commit:

- `env.local` and environment-specific secret files
- Supabase service role keys
- Firebase private credentials
- Google OAuth secrets
- OpenAI private keys

Only placeholder values are allowed in tracked config examples.

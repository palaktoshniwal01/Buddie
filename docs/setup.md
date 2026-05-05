# Buddie Setup Guide

This document covers local and cloud setup for Buddie MVP.

## 1) Flutter Setup

1. Install Flutter SDK from the official docs.
2. Run:
   - `flutter --version`
   - `flutter doctor`
3. From repo root:
   - `flutter pub get`
   - `flutter run --dart-define-from-file=env.local`

## 2) Supabase Setup

1. Create a Supabase project.
2. Copy:
   - Project URL -> `SUPABASE_URL`
   - Anon key -> `SUPABASE_ANON_KEY`
3. Enable Auth providers:
   - Email/Password
   - Google OAuth
4. Create required tables:
   - `users_profile`
   - `user_preferences`
   - `tasks`
   - `checkpoints`
   - `check_ins`
   - `workflow_templates`
   - `learning_profiles`
   - `calendar_connections`
   - `sync_logs`
   - `ai_usage_logs`
5. Enable RLS on all tables and write policy-per-user access.

## 3) Firebase Setup (FCM)

1. Create Firebase project.
2. Add Android app package.
3. Add desktop/web support if used for notification bridge.
4. Add config values in `env.local`.
5. Keep service account and private keys out of git.

## 4) Google Calendar API Setup

1. Open Google Cloud Console.
2. Enable Google Calendar API.
3. Create OAuth client credentials.
4. Configure redirect URI used by app auth flow.
5. Add client values to `env.local` placeholders.
6. Enforce rule: modify only Buddie-created events.

## 5) OpenAI Setup

1. Create API key in OpenAI dashboard.
2. Put key in `env.local` as `OPENAI_API_KEY`.
3. Use low temperature and strict JSON schema validation.
4. Keep AI side-effect free:
   - AI returns JSON only
   - DB writes and calendar updates are handled by backend/app logic

## 6) Environment File

Create `env.local` from `env.local.example`:

```bash
cp env.local.example env.local
```

Fill all placeholder values before running.

For local development, pass secrets into Flutter with:

```bash
flutter run --dart-define-from-file=env.local
```

## 7) GitHub as Source of Truth

- Push all code changes to `main` through commits/PRs.
- Avoid relying on editor-local state.
- Keep secrets in GitHub repository/organization secrets for CI.

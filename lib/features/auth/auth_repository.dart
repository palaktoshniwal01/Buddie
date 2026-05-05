import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../services/supabase_service.dart';

class AuthRepository {
  SupabaseClient? get _client => SupabaseService.client;

  Session? get currentSession => _client?.auth.currentSession;

  Stream<AuthState> get authStateChanges =>
      _client?.auth.onAuthStateChange ?? const Stream.empty();

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final client = _client;
    if (client == null) {
      throw Exception('Supabase is not configured yet.');
    }

    await client.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final client = _client;
    if (client == null) {
      throw Exception('Supabase is not configured yet.');
    }

    await client.auth.signUp(email: email, password: password);
  }

  Future<void> signInWithGoogle() async {
    final client = _client;
    if (client == null) {
      throw Exception('Supabase is not configured yet.');
    }

    await client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: kIsWeb ? null : 'io.supabase.flutter://login-callback/',
    );
  }

  Future<void> signOut() async {
    await _client?.auth.signOut();
  }
}

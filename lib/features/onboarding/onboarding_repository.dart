import 'package:supabase_flutter/supabase_flutter.dart';

import '../../services/supabase_service.dart';
import 'onboarding_profile.dart';

class OnboardingRepository {
  SupabaseClient? get _client => SupabaseService.client;

  Future<bool> isComplete(String userId) async {
    final client = _client;
    if (client == null) {
      return false;
    }

    final response = await client
        .from('user_preferences')
        .select('onboarding_completed')
        .eq('user_id', userId)
        .maybeSingle();

    return response?['onboarding_completed'] == true;
  }

  Future<void> save({
    required String userId,
    required OnboardingProfile profile,
  }) async {
    final client = _client;
    if (client == null) {
      throw Exception('Supabase is not configured yet.');
    }

    await client.from('user_preferences').upsert({
      'user_id': userId,
      ...profile.toJson(),
      'updated_at': DateTime.now().toIso8601String(),
    });
  }
}

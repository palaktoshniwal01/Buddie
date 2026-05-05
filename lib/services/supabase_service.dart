import 'package:supabase_flutter/supabase_flutter.dart';

import 'env_service.dart';

class SupabaseService {
  static Future<void> initialize() async {
    if (!EnvService.hasSupabaseConfig) {
      return;
    }

    await Supabase.initialize(
      url: EnvService.supabaseUrl,
      anonKey: EnvService.supabaseAnonKey,
    );
  }

  static SupabaseClient? get client {
    if (!EnvService.hasSupabaseConfig) {
      return null;
    }

    return Supabase.instance.client;
  }
}

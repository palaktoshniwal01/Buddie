class EnvService {
  static Future<void> load() async {}

  static const String supabaseUrl =
      String.fromEnvironment('SUPABASE_URL', defaultValue: '');
  static const String supabaseAnonKey =
      String.fromEnvironment('SUPABASE_ANON_KEY', defaultValue: '');
  static const String openAiApiKey =
      String.fromEnvironment('OPENAI_API_KEY', defaultValue: '');
  static const String firebaseWebApiKey =
      String.fromEnvironment('FIREBASE_WEB_API_KEY', defaultValue: '');
  static const String firebaseProjectId =
      String.fromEnvironment('FIREBASE_PROJECT_ID', defaultValue: '');
  static const String firebaseMessagingSenderId =
      String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID', defaultValue: '');
  static const String firebaseAppId =
      String.fromEnvironment('FIREBASE_APP_ID', defaultValue: '');
  static const String googleClientId =
      String.fromEnvironment('GOOGLE_CLIENT_ID', defaultValue: '');
  static const String googleClientSecret =
      String.fromEnvironment('GOOGLE_CLIENT_SECRET', defaultValue: '');
  static const String googleRedirectUri =
      String.fromEnvironment('GOOGLE_REDIRECT_URI', defaultValue: '');

  static bool get hasSupabaseConfig =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  static bool get hasOpenAiConfig => openAiApiKey.isNotEmpty;

  static bool get hasFirebaseConfig =>
      firebaseWebApiKey.isNotEmpty &&
      firebaseProjectId.isNotEmpty &&
      firebaseMessagingSenderId.isNotEmpty &&
      firebaseAppId.isNotEmpty;

  static bool get hasGoogleOAuthConfig =>
      googleClientId.isNotEmpty &&
      googleClientSecret.isNotEmpty &&
      googleRedirectUri.isNotEmpty;
}

/// Compile-time settings, the same flags the POS uses
/// (`--dart-define-from-file=../simple_pos/dart_defines.json`).
abstract final class AppConfig {
  static final String supabaseUrl =
      const String.fromEnvironment('SUPABASE_URL').trim();
  static final String supabaseAnonKey =
      const String.fromEnvironment('SUPABASE_ANON_KEY').trim();

  /// The shop's login email. When set, the login page only asks for the
  /// password (as the POS does).
  static final String authEmail =
      const String.fromEnvironment('SUPABASE_AUTH_EMAIL').trim();

  static bool get isConfigured => supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}

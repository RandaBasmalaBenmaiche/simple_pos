import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseProjectConfig {
  // Trimmed: a stray space in a pasted --dart-define value ends up
  // URL-encoded (%20) in every request and breaks login with "Failed to fetch".
  static final String url = const String.fromEnvironment('SUPABASE_URL').trim();
  static final String anonKey =
      const String.fromEnvironment('SUPABASE_ANON_KEY').trim();
  static const String syncIntervalSeconds = String.fromEnvironment(
    'SYNC_INTERVAL_SECONDS',
    defaultValue: '20',
  );

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;

  static Duration get syncInterval {
    final seconds = int.tryParse(syncIntervalSeconds) ?? 20;
    return Duration(seconds: seconds < 5 ? 5 : seconds);
  }

  static Future<void> initialize() async {
    if (!isConfigured) {
      return;
    }

    await Supabase.initialize(
      url: url,
      anonKey: anonKey,
    );
  }
}

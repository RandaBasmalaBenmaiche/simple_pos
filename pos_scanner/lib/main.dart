import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_state.dart';
import 'config.dart';
import 'pages/bluetooth_page.dart';
import 'pages/login_page.dart';
import 'pages/station_page.dart';

/// Whether Supabase is ready. False when not configured, or when it failed
/// to start (offline): the app then offers only Bluetooth mode.
bool _supabaseReady = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (AppConfig.isConfigured) {
    try {
      await Supabase.initialize(
        url: AppConfig.supabaseUrl,
        publishableKey: AppConfig.supabaseAnonKey,
      ).timeout(const Duration(seconds: 10));
      _supabaseReady = true;
    } catch (e) {
      debugPrint('Supabase did not start: $e');
    }
  }
  runApp(const ScannerApp());
}

class ScannerApp extends StatelessWidget {
  const ScannerApp({super.key});

  static Color seedFor(int storeId) =>
      storeId == 2 ? const Color(0xFF2E7D32) : const Color(0xFF6A1B9A);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: activeStore,
      builder: (context, storeId, _) => MaterialApp(
        title: 'ماسح الباركود',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: seedFor(storeId),
          useMaterial3: true,
        ),
        // The app is Arabic-only: lay everything out right-to-left.
        builder: (context, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
        home: _supabaseReady
            ? const AuthGate()
            : AppConfig.isConfigured
                ? const OfflineStartPage(
                    message: 'تعذر الاتصال بالخادم. تحقق من الإنترنت ثم أعد فتح التطبيق، '
                        'أو اعمل بدون إنترنت عبر البلوتوث.',
                  )
                : const _NotConfigured(),
      ),
    );
  }
}

/// Shows the login page until there is a Supabase session.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Supabase.instance.client.auth;
    return StreamBuilder<AuthState>(
      stream: auth.onAuthStateChange,
      builder: (context, _) =>
          auth.currentSession == null ? const LoginPage() : const StationPage(),
    );
  }
}

class _NotConfigured extends StatelessWidget {
  const _NotConfigured();

  @override
  Widget build(BuildContext context) => const OfflineStartPage(
        message: 'التطبيق غير مهيأ للإنترنت: يجب بناؤه مع SUPABASE_URL و SUPABASE_ANON_KEY '
            '(--dart-define-from-file=../simple_pos/dart_defines.json).',
      );
}

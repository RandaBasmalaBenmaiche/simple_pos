import 'dart:async';

import 'package:flutter/material.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/cubits/mode_cubit.dart';
import 'package:simple_pos/services/cubits/notification_cubit.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/pages/landing.dart';
import 'package:simple_pos/pages/login.dart';
import 'package:simple_pos/pages/reset_password.dart';
import 'package:simple_pos/services/auth/simple_auth_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_pos/services/local_database/dbFactory.dart';
import 'package:simple_pos/services/supabase/supabase_project_config.dart';
import 'package:simple_pos/services/supabase/web_realtime_service.dart';
import 'package:simple_pos/services/pos_api/pos_api_server.dart';
import 'package:simple_pos/services/sync/sync_service.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // The first frame no longer waits for startup work (Supabase, opening the
  // local database and its integrity checks, auth): a loading screen shows
  // while it runs.
  runApp(const Bootstrap());
}

/// Runs startup in order (Supabase → database → auth → online/offline mode)
/// and then shows the app.
Future<AppMode> _startUp() async {
  await SupabaseProjectConfig.initialize();
  await DBfactory.getDatabase();
  await SimpleAuthService.instance.initialize();

  // Apply the remembered online/offline choice before anything syncs.
  final initialMode = await ModeCubit.loadSaved();
  final startOnline = initialMode == AppMode.online;
  await WebRealtimeService.instance.setOnline(startOnline);
  await PosApiServer.instance.setOnline(startOnline);
  await SyncService.instance.setOnline(startOnline);
  return initialMode;
}

class Bootstrap extends StatefulWidget {
  const Bootstrap({super.key});

  @override
  State<Bootstrap> createState() => _BootstrapState();
}

class _BootstrapState extends State<Bootstrap> {
  late final Future<AppMode> _startup = _startUp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppMode>(
      future: _startup,
      builder: (context, snapshot) {
        final initialMode = snapshot.data;
        if (initialMode == null) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: snapshot.hasError
                    ? Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'تعذر تشغيل التطبيق\n${snapshot.error}',
                          textAlign: TextAlign.center,
                        ),
                      )
                    : const CircularProgressIndicator(),
              ),
            ),
          );
        }

        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => StoreCubit()),
            BlocProvider(create: (_) => ModeCubit(initialMode)),
            BlocProvider(create: (_) => NotificationCubit()),
            BlocProvider(create: (_) => ImportCubit()),
          ],
          child: const MainApp(),
        );
      },
    );
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // At the root so a mode change applies from any screen (including the
    // login page), not only while Landing is showing.
    return MultiBlocListener(
      listeners: [
        BlocListener<ModeCubit, AppMode>(
          listener: (context, mode) {
            final isOnline = mode == AppMode.online;
            unawaited(SyncService.instance.setOnline(isOnline));
            unawaited(WebRealtimeService.instance.setOnline(isOnline));
            unawaited(PosApiServer.instance.setOnline(isOnline));
          },
        ),
        // The scanner API serves the store this POS is working on.
        BlocListener<StoreCubit, int>(
          listener: (context, store) =>
              unawaited(PosApiServer.instance.setStore(store)),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorObservers: [routeObserver],
        home: const AuthGate(),
      ),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  void _onAuthChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (SimpleAuthService.instance.isLoggedIn.value) {
        unawaited(WebRealtimeService.instance.initialize());
        unawaited(PosApiServer.instance.initialize());
      }
      // Syncs if allowed; otherwise just updates the sync indicator
      // (e.g. to "not signed in" after logout).
      unawaited(SyncService.instance.triggerSync());
    });
  }

  @override
  void initState() {
    super.initState();
    SimpleAuthService.instance.isLoggedIn.addListener(_onAuthChanged);
    _onAuthChanged();
  }

  @override
  void dispose() {
    SimpleAuthService.instance.isLoggedIn.removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: SimpleAuthService.instance.isLoggedIn,
      builder: (context, isLoggedIn, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: SimpleAuthService.instance.isPasswordRecovery,
          builder: (context, isPasswordRecovery, __) {
            if (isPasswordRecovery) {
              return const ResetPasswordPage();
            }
            if (isLoggedIn) {
              return const Landing();
            }
            return const LoginPage();
          },
        );
      },
    );
  }
}

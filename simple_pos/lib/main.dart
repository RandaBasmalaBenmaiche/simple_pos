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
import 'package:simple_pos/services/sync/sync_service.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseProjectConfig.initialize();
  await DBfactory.getDatabase();
  await SimpleAuthService.instance.initialize();

  // Apply the remembered online/offline choice before anything syncs.
  final initialMode = await ModeCubit.loadSaved();
  final startOnline = initialMode == AppMode.online;
  await WebRealtimeService.instance.setOnline(startOnline);
  await SyncService.instance.setOnline(startOnline);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => StoreCubit()),
        BlocProvider(create: (_) => ModeCubit(initialMode)),
        BlocProvider(create: (_) => NotificationCubit()),
        BlocProvider(create: (_) => ImportCubit()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // At the root so a mode change applies from any screen (including the
    // login page), not only while Landing is showing.
    return BlocListener<ModeCubit, AppMode>(
      listener: (context, mode) {
        final isOnline = mode == AppMode.online;
        unawaited(SyncService.instance.setOnline(isOnline));
        unawaited(WebRealtimeService.instance.setOnline(isOnline));
      },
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

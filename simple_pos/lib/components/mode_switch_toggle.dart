import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_pos/components/sync_status_indicator.dart';
import 'package:simple_pos/services/auth/simple_auth_service.dart';
import 'package:simple_pos/services/cubits/mode_cubit.dart';
import 'package:simple_pos/services/sync/sync_service.dart';
import 'package:simple_pos/styles/my_colors.dart';

class ModeToggle extends StatelessWidget {
  const ModeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ModeCubit, AppMode>(
      builder: (context, currentMode) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              const Text("Offline", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),),
              Switch(
                value: currentMode == AppMode.online,
                onChanged: (value) {
                  context.read<ModeCubit>().setMode(value ? AppMode.online : AppMode.offline);
                  // Logged in offline (no Supabase session): online mode
                  // can't sync, so say so instead of silently doing nothing.
                  final auth = SimpleAuthService.instance;
                  if (value &&
                      auth.isLoggedIn.value &&
                      auth.isConfigured &&
                      !SyncService.instance.isAuthenticated) {
                    promptOnlineLogin(context);
                  }
                },
              ),
              Text("Online", style: TextStyle(fontWeight: FontWeight.bold, color: MyColors.mainColor(context)),),
            ],
          ),
        );
      },
    );
  }
}

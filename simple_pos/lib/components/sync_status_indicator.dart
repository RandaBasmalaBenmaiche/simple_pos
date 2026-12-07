import 'package:flutter/material.dart';
import 'package:simple_pos/services/auth/simple_auth_service.dart';
import 'package:simple_pos/services/supabase/web_realtime_service.dart';
import 'package:simple_pos/services/pos_api/pos_api_server.dart';
import 'package:simple_pos/services/sync/sync_service.dart';

/// Logs out (online or offline session) and returns to the login page.
Future<void> logoutToLogin(BuildContext context) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  await WebRealtimeService.instance.dispose();
  await PosApiServer.instance.dispose();
  await SimpleAuthService.instance.logout();
  navigator.popUntil((route) => route.isFirst);
}

/// Online mode needs a Supabase session to sync. After an offline login there
/// is none, so explain that and offer to go log in online.
Future<void> promptOnlineLogin(BuildContext context) async {
  final goLogin = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('سجّل الدخول عبر الإنترنت للمزامنة'),
      content: const Text(
        'دخلت بوضع غير متصل، لذلك لا تتم مزامنة أي تغيير.\n'
        'التغييرات محفوظة على هذا الجهاز وستُرفع بعد تسجيل الدخول عبر الإنترنت.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('لاحقاً'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('تسجيل الدخول الآن'),
        ),
      ],
    ),
  );
  if (goLogin == true && context.mounted) {
    await logoutToLogin(context);
  }
}

/// App-bar badge showing whether local changes have reached Supabase.
/// Hidden in builds without Supabase configured.
class SyncStatusIndicator extends StatelessWidget {
  const SyncStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SyncStatus>(
      valueListenable: SyncService.instance.status,
      builder: (context, status, _) {
        if (status.phase == SyncPhase.disabled) return const SizedBox.shrink();

        final (icon, color, label, tooltip) = _describe(status);
        return Tooltip(
          message: tooltip,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () => _onTap(context, status),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (status.phase == SyncPhase.syncing)
                    const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                    )
                  else
                    Icon(icon, color: color, size: 28),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static (IconData, Color, String, String) _describe(SyncStatus s) {
    final waiting = s.pending > 0 ? ' (${s.pending})' : '';
    switch (s.phase) {
      case SyncPhase.offline:
        return (
          Icons.cloud_off,
          Colors.white70,
          'غير متصل$waiting',
          'وضع غير متصل: لا مزامنة. ${s.pending} تغيير في الانتظار.',
        );
      case SyncPhase.signedOut:
        return (
          Icons.sync_disabled,
          Colors.orangeAccent,
          'غير مسجل$waiting',
          'لا تتم المزامنة: سجّل الدخول عبر الإنترنت.',
        );
      case SyncPhase.syncing:
        return (Icons.sync, Colors.white, 'مزامنة...', 'جارٍ المزامنة');
      case SyncPhase.failed:
        return (
          Icons.error_outline,
          Colors.redAccent.shade100,
          'فشل$waiting',
          'فشلت المزامنة الأخيرة، ستُعاد المحاولة تلقائياً.\n${s.error ?? ''}',
        );
      case SyncPhase.pending:
        return (
          Icons.cloud_upload,
          Colors.amberAccent,
          '${s.pending} في الانتظار',
          '${s.pending} تغيير لم يُرفع بعد',
        );
      case SyncPhase.synced:
      case SyncPhase.disabled:
        return (Icons.cloud_done, Colors.white, 'متزامن', 'كل التغييرات متزامنة');
    }
  }

  static void _onTap(BuildContext context, SyncStatus status) {
    final messenger = ScaffoldMessenger.of(context);
    void say(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));

    switch (status.phase) {
      case SyncPhase.signedOut:
        promptOnlineLogin(context);
      case SyncPhase.offline:
        say('وضع غير متصل: ${status.pending} تغيير محفوظ على الجهاز. فعّل الاتصال للمزامنة.');
      case SyncPhase.failed:
      case SyncPhase.pending:
        say('جارٍ إعادة المزامنة...');
        SyncService.instance.triggerSync();
      case SyncPhase.syncing:
        break;
      case SyncPhase.synced:
      case SyncPhase.disabled:
        say('كل التغييرات متزامنة');
    }
  }
}

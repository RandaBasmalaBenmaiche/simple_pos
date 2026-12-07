import 'package:flutter/foundation.dart';

/// Debug-only logging: behaves like `print`, but is a no-op in release
/// builds (Dart does not strip `print()` calls from release builds on its
/// own, so hot paths that log on every write/sync tick would otherwise pay
/// for it in production too).
void logDebug(Object? message) {
  if (kDebugMode) {
    // ignore: avoid_print
    print(message);
  }
}

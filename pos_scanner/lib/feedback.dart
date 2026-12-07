import 'feedback_stub.dart' if (dart.library.js_interop) 'feedback_web.dart' as impl;

/// Beep + vibration after a scan, like a handheld scanner.
abstract final class ScanFeedback {
  static void success() => impl.signal(ok: true);
  static void error() => impl.signal(ok: false);
}

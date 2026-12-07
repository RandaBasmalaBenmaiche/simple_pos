import 'dart:js_interop';

import 'package:web/web.dart' as web;

web.AudioContext? _audio;

/// A short high beep (ok) or a longer low one (error), plus a vibration on
/// phones that support it. Failures are ignored: feedback is a nicety.
void signal({required bool ok}) {
  try {
    final audio = _audio ??= web.AudioContext();
    if (audio.state == 'suspended') audio.resume();
    final oscillator = audio.createOscillator();
    final gain = audio.createGain();
    oscillator.type = ok ? 'sine' : 'square';
    oscillator.frequency.value = ok ? 880 : 220;
    gain.gain.value = ok ? 0.15 : 0.08;
    oscillator.connect(gain);
    gain.connect(audio.destination);
    final now = audio.currentTime;
    oscillator.start(now);
    oscillator.stop(now + (ok ? 0.12 : 0.3));
  } catch (_) {}

  try {
    final pattern = ok ? <int>[60] : <int>[80, 60, 80];
    web.window.navigator.vibrate(pattern.map((ms) => ms.toJS).toList().toJS);
  } catch (_) {}
}

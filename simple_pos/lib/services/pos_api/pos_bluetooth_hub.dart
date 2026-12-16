import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:universal_ble/universal_ble.dart';

import '../utils/log.dart';
import 'ble_framing.dart';
import 'pos_api_server.dart';
import 'pos_bluetooth_session.dart';

/// A phone linked over Bluetooth, as the POS shows it.
@immutable
class BluetoothPhone {
  const BluetoothPhone({required this.deviceId, required this.name, required this.connected});

  final String deviceId;
  final String name;
  final bool connected;
}

/// Phones linked to this POS over Bluetooth, for scanning without internet.
///
/// The POS (Chrome, Web Bluetooth) is the central: the cashier picks a phone
/// in Chrome's list ([connectPhone], from a button press), then the POS keeps
/// it connected, reconnecting by itself after a drop while the page stays
/// open. After a page reload the phone must be picked again (Chrome doesn't
/// expose remembered devices without a flag). Each phone talks to the shared
/// request handler through a [PosBluetoothSession].
class PosBluetoothHub {
  PosBluetoothHub._();

  static final PosBluetoothHub instance = PosBluetoothHub._();

  final Map<String, _PhoneLink> _links = {};

  /// The linked phones (connected or reconnecting).
  final ValueNotifier<List<BluetoothPhone>> phones = ValueNotifier(const []);

  int get connectedCount => phones.value.where((p) => p.connected).length;

  /// Whether this browser can do Bluetooth (Chrome or Edge, with an adapter).
  Future<AvailabilityState> availability() async {
    if (!kIsWeb) return AvailabilityState.unsupported;
    try {
      return await UniversalBle.getBluetoothAvailabilityState();
    } catch (_) {
      return AvailabilityState.unsupported;
    }
  }

  /// Opens Chrome's device list (call it straight from a button press) and
  /// links the chosen phone. Returns false if the cashier closed the list.
  Future<bool> connectPhone() async {
    final BleDevice device;
    try {
      device = await UniversalBle.requestDevice(
        // Either filter lists a phone (Chrome joins them with "or"). The phone
        // sends the service UUID in its scan response, which Chrome only gets
        // while scanning actively; the name (SCAN-xx) is in the advertisement.
        scanFilter: ScanFilter(
          withServices: [PosBle.serviceUuid],
          withNamePrefix: [PosBle.namePrefix],
        ),
      );
    } catch (e) {
      // Closing the list is not an error.
      final text = '$e'.toLowerCase();
      if (text.contains('cancel') || text.contains('notfounderror')) return false;
      rethrow;
    }
    final link = _links.putIfAbsent(
      device.deviceId,
      () => _PhoneLink(this, device.deviceId, device.name ?? 'هاتف'),
    );
    link.forgotten = false;
    _changed();
    await link.connect(reportErrors: true);
    return true;
  }

  /// Unlinks [phone]: disconnects it and stops reconnecting.
  Future<void> forget(BluetoothPhone phone) async {
    final link = _links.remove(phone.deviceId);
    _changed();
    await link?.forget();
  }

  void broadcastStation(Map<String, dynamic> info) {
    for (final link in _links.values) {
      link.session?.sendStation(info);
    }
  }

  void broadcastCart(Map<String, dynamic> cart) {
    for (final link in _links.values) {
      link.session?.sendCart(cart);
    }
  }

  void _changed() {
    phones.value = [
      for (final link in _links.values)
        BluetoothPhone(
          deviceId: link.deviceId,
          name: link.session?.phoneName ?? link.name,
          connected: link.session != null,
        ),
    ];
  }
}

class _PhoneLink {
  _PhoneLink(this._hub, this.deviceId, this.name);

  final PosBluetoothHub _hub;
  final String deviceId;
  final String name;
  bool forgotten = false;

  /// Set while connected and subscribed.
  PosBluetoothSession? session;

  StreamSubscription<Uint8List>? _values;
  StreamSubscription<bool>? _connection;
  Timer? _retry;
  bool _connecting = false;
  int _failures = 0;

  /// Connects and subscribes. With [reportErrors] (the cashier's click) a
  /// failure is thrown; either way another attempt is scheduled.
  Future<void> connect({bool reportErrors = false}) async {
    if (_connecting || session != null || forgotten) return;
    _connecting = true;
    _retry?.cancel();
    try {
      await UniversalBle.connect(deviceId, timeout: const Duration(seconds: 20));
      // Services and subscriptions don't survive a disconnection.
      await UniversalBle.discoverServices(deviceId);
      final handler = await PosApiServer.instance.handler();
      final newSession = PosBluetoothSession(
        handler: handler,
        write: (chunk) => UniversalBle.write(
          deviceId,
          PosBle.serviceUuid,
          PosBle.toPhoneUuid,
          chunk,
        ),
      );
      await _values?.cancel();
      _values = UniversalBle.characteristicValueStream(deviceId, PosBle.toPosUuid)
          .listen(newSession.onBytes);
      _connection ??= UniversalBle.connectionStream(deviceId).listen((connected) {
        if (!connected) _onDisconnected();
      });
      await UniversalBle.subscribeNotifications(deviceId, PosBle.serviceUuid, PosBle.toPosUuid);
      session = newSession;
      _failures = 0;
      // The phone answers the subscription with its hello; the station info
      // goes back then. Show the phone as connected right away.
      _hub._changed();
    } catch (e) {
      logDebug('Bluetooth link to $name failed: $e');
      _scheduleRetry();
      if (reportErrors) rethrow;
    } finally {
      _connecting = false;
    }
  }

  void _onDisconnected() {
    if (session == null) return; // a failed attempt: already rescheduled
    session?.close();
    session = null;
    _hub._changed();
    _scheduleRetry();
  }

  void _scheduleRetry() {
    if (forgotten) return;
    _failures++;
    _retry?.cancel();
    // 3 s, 6 s, … up to 30 s between attempts.
    final seconds = (3 * _failures).clamp(3, 30);
    _retry = Timer(Duration(seconds: seconds), () => unawaited(_reconnect()));
    _hub._changed();
  }

  Future<void> _reconnect() => connect();

  Future<void> forget() async {
    forgotten = true;
    _retry?.cancel();
    session?.close();
    session = null;
    await _values?.cancel();
    await _connection?.cancel();
    try {
      await UniversalBle.disconnect(deviceId);
    } catch (_) {}
  }
}

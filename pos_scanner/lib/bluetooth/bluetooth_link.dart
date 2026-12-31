import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_ble/universal_ble.dart';

import '../ble_framing.dart';
import '../pos_link.dart';
import '../protocol.dart';
import 'peer_session.dart';

enum BluetoothLinkState {
  starting,
  permissionDenied,
  bluetoothOff,
  unsupported,

  /// Visible: waiting for the POS to connect (or connected).
  advertising,
  error,
}

/// The phone as a Bluetooth device the POS (Chrome) connects to, for scanning
/// without internet (Android only). Only sale works this way: the POS refuses
/// stock requests over Bluetooth, and the scanner hides المخزن.
///
/// GATT: one service with `to_pos` (notify: phone → POS) and `to_phone`
/// (write: POS → phone); see ble_framing.dart. The central that subscribes
/// to `to_pos` is "the POS"; the latest one wins.
class BluetoothPosLink implements PosLink {
  BluetoothPosLink._(this.name) : session = BluetoothPeerSession(name: name);

  /// Creates the link with this phone's saved name (made once: SCAN-xx).
  static Future<BluetoothPosLink> create() async {
    final prefs = await SharedPreferences.getInstance();
    var name = prefs.getString(_nameKey);
    if (name == null || name.isEmpty) {
      name = '${PosBle.namePrefix}${10 + Random().nextInt(90)}';
      await prefs.setString(_nameKey, name);
    }
    return BluetoothPosLink._(name);
  }

  static const _nameKey = 'bluetooth_name';

  /// Short and Latin: it shares the 31-byte advertisement with the 128-bit
  /// service UUID, and is what the cashier picks in Chrome's list.
  final String name;
  final BluetoothPeerSession session;

  final ValueNotifier<BluetoothLinkState> state = ValueNotifier(BluetoothLinkState.starting);
  String? errorMessage;

  final List<StreamSubscription<Object?>> _subscriptions = [];
  String? _central; // lower-case device id of the POS
  bool _stopped = false;

  /// Android's answer to the last startAdvertising: null when advertising,
  /// else its error. Android answers through advertisingStateStream, not
  /// through startAdvertising's future.
  Completer<String?>? _advertiseResult;

  static String _id(String value) => value.toLowerCase();

  // ---- PosLink ---------------------------------------------------------------

  @override
  ValueListenable<PosStation?> get station => session.station;

  @override
  ValueListenable<CartSnapshot?> get cart => session.cart;

  @override
  Future<PosApiResult> send(
    String type, [
    Map<String, dynamic> payload = const {},
    String? requestId,
  ]) =>
      session.request(type, payload, requestId);

  @override
  void acceptResult(PosApiResult result) =>
      session.acceptCart(result.cartOf(session.station.value?.id ?? ''));

  @override
  bool get supportsStock => false;

  @override
  String get title => 'بلوتوث • $name';

  @override
  String get waitingMessage =>
      'في انتظار نقطة البيع.\nعلى الحاسوب: «ماسح الهاتف» ← «ربط هاتف بالبلوتوث» ثم اختر $name';

  // ---- Bluetooth -------------------------------------------------------------

  /// Asks for the permissions, sets up the service and starts advertising.
  /// Call again to retry after a failure (e.g. Bluetooth turned on).
  Future<void> start() async {
    _stopped = false;
    state.value = BluetoothLinkState.starting;
    try {
      final permissions = await [
        Permission.bluetoothAdvertise,
        Permission.bluetoothConnect,
      ].request();
      if (permissions.values.any((s) => !s.isGranted && !s.isLimited)) {
        state.value = BluetoothLinkState.permissionDenied;
        return;
      }

      final readiness = await UniversalBlePeripheral.getAvailabilityState();
      switch (readiness) {
        case PeripheralReadinessState.unsupported:
          state.value = BluetoothLinkState.unsupported;
          return;
        case PeripheralReadinessState.bluetoothOff:
          state.value = BluetoothLinkState.bluetoothOff;
          return;
        case PeripheralReadinessState.unauthorized:
          state.value = BluetoothLinkState.permissionDenied;
          return;
        case PeripheralReadinessState.ready:
        case PeripheralReadinessState.unknown:
          break;
      }

      _listen();
      await UniversalBlePeripheral.clearServices();
      await UniversalBlePeripheral.addService(
        BlePeripheralService(
          uuid: PosBle.serviceUuid,
          characteristics: [
            BlePeripheralCharacteristic(
              uuid: PosBle.toPosUuid,
              properties: [CharacteristicProperty.notify],
              permissions: [PeripheralAttributePermission.readable],
            ),
            BlePeripheralCharacteristic(
              uuid: PosBle.toPhoneUuid,
              properties: [CharacteristicProperty.write],
              permissions: [PeripheralAttributePermission.writeable],
            ),
          ],
        ),
      );
      final error = await _advertise();
      if (_stopped) return;
      if (error == null) {
        state.value = BluetoothLinkState.advertising;
      } else {
        _showAdvertisingError(error);
      }
    } catch (e) {
      errorMessage = '$e';
      state.value = BluetoothLinkState.error;
    }
  }

  void _showAdvertisingError(String error) {
    if (error.toLowerCase().contains('unsupported')) {
      state.value = BluetoothLinkState.unsupported;
      return;
    }
    final lower = error.toLowerCase();
    final hint = lower.contains('too large')
        ? 'اسم البلوتوث في الهاتف طويل جداً: غيّره إلى اسم قصير (مثل SCAN-1) من إعدادات البلوتوث، ثم أعد المحاولة.'
        : lower.contains('too many')
            ? 'تطبيق آخر يستعمل البلوتوث: أغلقه، أو أطفئ البلوتوث وشغّله، ثم أعد المحاولة.'
            : 'أطفئ البلوتوث وشغّله، ثم أعد المحاولة.';
    errorMessage = '$hint\n($error)';
    state.value = BluetoothLinkState.error;
  }

  /// Turns Bluetooth on (Android asks the user), then starts.
  Future<void> enableBluetoothAndStart() async {
    try {
      await UniversalBle.enableBluetooth();
    } catch (_) {
      // The user may still turn it on from the settings.
    }
    await start();
  }

  /// Starts advertising (stopping first when [restart]) and returns null once
  /// Android advertises, or its error.
  ///
  /// The 128-bit service UUID goes in the scan response: the primary packet
  /// (31 bytes) then only holds the name. With both in it, any name over 8
  /// characters overflows ("Data too large"), and Android may still put the
  /// phone's previous, longer name in the first advertisement: the plugin
  /// renames the adapter just before advertising.
  Future<String?> _advertise({bool restart = false}) async {
    if (restart) {
      try {
        await UniversalBlePeripheral.stopAdvertising();
      } catch (_) {}
    }
    final result = _advertiseResult = Completer<String?>();
    try {
      await UniversalBlePeripheral.startAdvertising(
        services: [PosBle.serviceUuid],
        localName: name,
        platformConfig: PeripheralPlatformConfig(
          android: PeripheralAndroidOptions(addServicesInScanResponse: true),
        ),
      );
    } catch (e) {
      if (!'$e'.toLowerCase().contains('already')) return '$e';
      return null; // already advertising
    }
    final error = await result.future.timeout(
      const Duration(seconds: 6),
      onTimeout: () async {
        final current = await UniversalBlePeripheral.getAdvertisingState();
        return current == PeripheralAdvertisingState.advertising
            ? null
            : 'no answer from Android ($current)';
      },
    );
    if (identical(_advertiseResult, result)) _advertiseResult = null;
    return error;
  }

  void _onAdvertisingState(BlePeripheralAdvertisingStateChanged event) {
    final String? outcome;
    switch (event.state) {
      case PeripheralAdvertisingState.advertising:
        outcome = null;
      case PeripheralAdvertisingState.error:
        final error = event.error ?? 'error';
        // Asked to start while already advertising: still visible.
        outcome = error.toLowerCase().contains('already') ? null : error;
      default:
        return;
    }
    final pending = _advertiseResult;
    if (pending != null && !pending.isCompleted) {
      pending.complete(outcome);
    } else if (outcome != null && !_stopped) {
      // Advertising failed later on (e.g. after the POS left).
      _showAdvertisingError(outcome);
    }
  }

  void _listen() {
    if (_subscriptions.isNotEmpty) return;
    UniversalBlePeripheral.setWriteRequestHandlers((deviceId, characteristicId, offset, value) {
      if (_id(characteristicId) == PosBle.toPhoneUuid &&
          _id(deviceId) == _central &&
          offset == 0 &&
          value != null) {
        session.onBytes(value);
      }
      return PeripheralWriteRequestResult();
    });
    _subscriptions.addAll([
      UniversalBlePeripheral.advertisingStateStream.listen(_onAdvertisingState),
      UniversalBlePeripheral.characteristicSubscriptionStream.listen((event) {
        if (_id(event.characteristicId) != PosBle.toPosUuid) return;
        if (event.isSubscribed) {
          unawaited(_attach(event.deviceId));
        } else if (_id(event.deviceId) == _central) {
          _detach();
        }
      }),
      UniversalBlePeripheral.connectionStateStream.listen((event) {
        if (!event.connected && _id(event.deviceId) == _central) _detach();
      }),
      UniversalBlePeripheral.mtuChangedStream.listen((event) async {
        if (_id(event.deviceId) != _central) return;
        final notify = await _maximumNotifyLength(event.deviceId);
        session.updateMaxChunk(notify ?? event.mtu - 3);
      }),
    ]);
  }

  /// The plugin keys its MTU table by the address as Android writes it
  /// (upper case), while ids may reach Dart in another case: try both.
  static Future<int?> _maximumNotifyLength(String deviceId) async {
    for (final id in {deviceId, deviceId.toUpperCase(), deviceId.toLowerCase()}) {
      try {
        final length = await UniversalBlePeripheral.getMaximumNotifyLength(id);
        if (length != null) return length;
      } catch (_) {}
    }
    return null;
  }

  Future<void> _attach(String device) async {
    final central = _id(device);
    _central = central;
    final notify = await _maximumNotifyLength(device);
    if (_central != central || _stopped) return;
    session.attach(
      (chunk) => UniversalBlePeripheral.updateCharacteristicValue(
        characteristicId: PosBle.toPosUuid,
        value: chunk,
        deviceId: device,
      ),
      maxChunk: notify ?? BleFrame.minChunk,
    );
  }

  void _detach() {
    _central = null;
    session.detach();
    // Stay visible so the POS can reconnect. Restarted: a connection may have
    // ended the advertising on the radio while Android still counts it as
    // started (a plain start would answer "already started").
    if (!_stopped) {
      unawaited(_advertise(restart: true).then((error) {
        if (error != null && !_stopped) _showAdvertisingError(error);
      }));
    }
  }

  /// Stops advertising and removes the service (leaving Bluetooth mode).
  Future<void> stop() async {
    _stopped = true;
    for (final subscription in _subscriptions) {
      await subscription.cancel();
    }
    _subscriptions.clear();
    UniversalBlePeripheral.setWriteRequestHandlers(null);
    _central = null;
    session.detach();
    try {
      await UniversalBlePeripheral.stopAdvertising();
      await UniversalBlePeripheral.clearServices();
    } catch (_) {}
  }

  @override
  void dispose() {
    unawaited(stop().whenComplete(() {
      session.dispose();
      state.dispose();
    }));
  }
}

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../app_state.dart';
import '../pos_api_client.dart';
import '../pos_link.dart';
import '../protocol.dart';
import 'bluetooth_page.dart';
import 'scanner_page.dart';

/// Picks the store and the POS station to scan into. Opens the scanner by
/// itself when exactly one station is online.
class StationPage extends StatefulWidget {
  const StationPage({super.key});

  @override
  State<StationPage> createState() => _StationPageState();
}

class _StationPageState extends State<StationPage> {
  late final PosApiClient _client = PosApiClient(Supabase.instance.client);

  /// Store the scanner was auto-opened for, so going back doesn't reopen it.
  int? _autoOpenedFor;

  @override
  void initState() {
    super.initState();
    _client.stations.addListener(_maybeAutoOpen);
    _client.connect(activeStore.value);
  }

  @override
  void dispose() {
    _client.stations.removeListener(_maybeAutoOpen);
    _client.disconnect();
    super.dispose();
  }

  void _setStore(int storeId) {
    if (storeId == activeStore.value) return;
    activeStore.value = storeId;
    _autoOpenedFor = null;
    _client.connect(storeId);
    setState(() {});
  }

  void _maybeAutoOpen() {
    final stations = _client.stations.value;
    if (stations.length != 1 || _autoOpenedFor == activeStore.value) return;
    if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
    _autoOpenedFor = activeStore.value;
    _open(stations.single);
  }

  Future<void> _open(PosStation station) async {
    final link = RealtimePosLink(_client, station.id);
    try {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => ScannerPage(link: link)),
      );
    } finally {
      link.dispose();
    }
  }

  Future<void> _logout() async {
    await _client.disconnect();
    await Supabase.instance.client.auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر نقطة البيع'),
        actions: [
          IconButton(
            tooltip: 'تسجيل الخروج',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: 1, label: Text('المتجر 1'), icon: Icon(Icons.store)),
              ButtonSegment(value: 2, label: Text('المتجر 2'), icon: Icon(Icons.hardware)),
            ],
            selected: {activeStore.value},
            onSelectionChanged: (s) => _setStore(s.single),
          ),
          const SizedBox(height: 16),
          if (BluetoothPage.isAvailable) ...[
            const BluetoothModeButton(),
            const SizedBox(height: 16),
          ],
          _ConnectionBanner(client: _client),
          const SizedBox(height: 8),
          ValueListenableBuilder<List<PosStation>>(
            valueListenable: _client.stations,
            builder: (context, stations, _) {
              if (stations.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(Icons.point_of_sale, size: 48, color: theme.disabledColor),
                        const SizedBox(height: 8),
                        Text('لا توجد نقطة بيع مفتوحة', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 8),
                        const Text(
                          'افتح تطبيق نقطة البيع على الحاسوب، في الوضع المتصل (online) '
                          'وعلى نفس المتجر، وسيظهر هنا تلقائياً.',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }
              return Column(
                children: [
                  for (final station in stations)
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.point_of_sale),
                        title: Text(station.label),
                        subtitle: Text(
                          station.checkoutOpen ? 'صفحة البيع مفتوحة' : 'صفحة البيع مغلقة',
                        ),
                        trailing: const Icon(Icons.chevron_left),
                        onTap: () => _open(station),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ConnectionBanner extends StatelessWidget {
  const _ConnectionBanner({required this.client});

  final PosApiClient client;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([client.connected, client.problem]),
      builder: (context, _) {
        final scheme = Theme.of(context).colorScheme;
        final problem = client.problem.value;
        final (icon, text, color) = client.connected.value
            ? (Icons.cloud_done, 'متصل بالخادم', scheme.primary)
            : problem != null
                ? (Icons.cloud_off, problem, scheme.error)
                : (Icons.cloud_sync, 'جارٍ الاتصال…', scheme.outline);
        return Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 6),
            Expanded(child: Text(text, style: TextStyle(color: color))),
          ],
        );
      },
    );
  }
}

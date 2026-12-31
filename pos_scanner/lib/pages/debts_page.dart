import 'package:flutter/material.dart';

import '../pos_link.dart';
import '../protocol.dart';
import '../widgets/customer_history.dart';
import '../widgets/format.dart';

/// "الديون": what clients owe in total, then each of them, highest debt
/// first. [onOpen] opens a client; the list is loaded again afterwards.
class DebtsPage extends StatefulWidget {
  const DebtsPage({super.key, required this.link, required this.onOpen});

  final PosLink link;
  final Future<void> Function(ApiCustomer customer) onOpen;

  @override
  State<DebtsPage> createState() => _DebtsPageState();
}

class _DebtsPageState extends State<DebtsPage> {
  List<ApiCustomer> _customers = const [];
  double _total = 0;
  int _count = 0;
  bool _busy = false;
  bool _loaded = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// The first page, or the next one with [more].
  Future<void> _load({bool more = false}) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final result = await widget.link
        .send(PosApiRequests.customerDebtors, {'offset': more ? _customers.length : 0});
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (!result.ok) {
        _error = posErrorText(result);
        return;
      }
      _loaded = true;
      final page = result.customers;
      // Debts may have changed between two pages: never show a client twice.
      final known = {if (more) for (final c in _customers) c.id};
      _customers = [
        if (more) ..._customers,
        for (final c in page)
          if (!known.contains(c.id)) c,
      ];
      _count = page.isEmpty ? _customers.length : (result.data['count'] as num?)?.toInt() ?? 0;
      _total = (result.data['total_debt'] as num?)?.toDouble() ?? 0;
    });
  }

  Future<void> _open(ApiCustomer customer) async {
    await widget.onOpen(customer);
    if (mounted) await _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الديون'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: _busy ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_loaded)
            Container(
              width: double.infinity,
              color: Colors.red.shade700,
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  const Text('مجموع الديون',
                      style: TextStyle(color: Colors.white, fontSize: 18)),
                  FittedBox(
                    child: Text(
                      formatPrice(_total),
                      style: const TextStyle(
                          color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
                    ),
                  ),
                  Text('عدد الزبائن: $_count',
                      style: const TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
            ),
          Expanded(
            child: ListView(
              children: [
                if (_loaded && _customers.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('لا يوجد زبون عليه دين',
                        textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
                  ),
                for (final c in _customers) CustomerTile(customer: c, onTap: () => _open(c)),
                LoadMore(
                  busy: _busy,
                  error: _error,
                  hasMore: !_loaded || _customers.length < _count,
                  onPressed: () => _load(more: _customers.isNotEmpty),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A client in a list: name, number, phone and debt.
class CustomerTile extends StatelessWidget {
  const CustomerTile({super.key, required this.customer, required this.onTap});

  final ApiCustomer customer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(
          customer.name,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        subtitle: Text('#${customer.number.toString().padLeft(3, '0')}'
            '${customer.phone.isEmpty ? '' : '  •  ${customer.phone}'}'),
        trailing: Text(
          formatPrice(customer.debt),
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: customer.debt > 0 ? Colors.red.shade700 : null,
          ),
        ),
        onTap: onTap,
      );
}

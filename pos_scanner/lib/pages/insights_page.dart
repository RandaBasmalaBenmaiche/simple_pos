import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../pos_link.dart';
import '../protocol.dart';
import '../widgets/format.dart';

enum _Period { today, week, month30, thisMonth }

/// The shop's figures, computed by the POS. Asks for the Private Space PIN,
/// which the POS checks; it is kept only while this page is open.
class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key, required this.link});

  final PosLink link;

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  static const _weekdayNames = [
    'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد',
  ];
  static const _periodNames = {
    _Period.today: 'اليوم',
    _Period.week: '7 أيام',
    _Period.month30: '30 يوماً',
    _Period.thisMonth: 'هذا الشهر',
  };
  static const _rankings = {'quantity': 'الكمية', 'revenue': 'المبيعات', 'profit': 'الربح'};

  final _pin = TextEditingController();

  /// Accepted by the POS; null shows the PIN form.
  String? _acceptedPin;
  _Period _period = _Period.month30;
  String _ranking = 'quantity';
  Map<String, dynamic>? _data;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  static String _day(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  Future<void> _load() async {
    final pin = _acceptedPin ?? _pin.text.trim();
    if (_busy || pin.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
      _data = null;
    });
    final now = DateTime.now();
    final from = switch (_period) {
      _Period.today => now,
      _Period.week => DateTime(now.year, now.month, now.day - 6),
      _Period.month30 => DateTime(now.year, now.month, now.day - 29),
      _Period.thisMonth => DateTime(now.year, now.month),
    };
    final result = await widget.link.send(
      PosApiRequests.insights,
      {'pin': pin, 'from': _day(from), 'to': _day(now)},
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      if (result.ok) {
        _acceptedPin = pin;
        _data = result.data;
        return;
      }
      _error = posErrorText(result);
      if (result.errorCode == PosApiErrors.wrongPin) {
        _acceptedPin = null;
        _pin.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('تحليلات المتجر')),
        body: _acceptedPin == null ? _buildPinForm() : _buildInsights(),
      );

  Widget _buildPinForm() => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Icon(Icons.lock, size: 56),
              const SizedBox(height: 12),
              const Text('أدخل كلمة مرور الفضاء الخاص',
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 19)),
              const SizedBox(height: 16),
              TextField(
                controller: _pin,
                autofocus: true,
                obscureText: true,
                enableSuggestions: false,
                autocorrect: false,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24),
                decoration: const InputDecoration(border: OutlineInputBorder()),
                onSubmitted: (_) => _load(),
              ),
              if (_error != null) _errorText(),
              const SizedBox(height: 16),
              FilledButton(
                style: FilledButton.styleFrom(minimumSize: const Size(200, 54)),
                onPressed: _busy ? null : _load,
                child: _busy
                    ? const SizedBox.square(
                        dimension: 22, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('دخول', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      );

  Widget _errorText() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text(
          _error!,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Theme.of(context).colorScheme.error,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      );

  // ---- figures -------------------------------------------------------------

  static double _n(Object? v) => v is num ? v.toDouble() : 0;

  static List<Map<String, dynamic>> _list(Object? v) => [
        if (v is List)
          for (final e in v)
            if (e is Map) Map<String, dynamic>.from(e),
      ];

  static Map<String, dynamic> _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : {};

  Widget _buildInsights() {
    final data = _data;
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        Wrap(
          spacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final MapEntry(key: period, value: name) in _periodNames.entries)
              ChoiceChip(
                label: Text(name),
                selected: _period == period,
                onSelected: _busy
                    ? null
                    : (_) {
                        _period = period;
                        _load();
                      },
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (_busy)
          const Padding(
            padding: EdgeInsets.all(48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_error != null) ...[
          _errorText(),
          Center(
            child: FilledButton.tonal(onPressed: _load, child: const Text('إعادة المحاولة')),
          ),
        ] else if (data != null) ...[
          _buildTotals(_map(data['totals']), _map(data['previous'])),
          _buildProducts(_map(data['products'])),
          _buildRestock(data),
          _buildCustomers(data),
          _buildIdle(data),
          _buildBars('أفضل الأيام', 'متوسط مبيعات اليوم الواحد', [
            if (data['weekdays'] case final List days)
              for (final (i, v) in days.take(7).indexed)
                if (v != null) (_weekdayNames[i], _n(v)),
          ]),
          _buildBars('أفضل الساعات', 'مجموع المبيعات في كل ساعة', _hours(data['hours'])),
        ],
      ],
    );
  }

  /// From the first to the last hour with sales.
  static List<(String, double)> _hours(Object? raw) {
    final hours = [if (raw is List) for (final v in raw) _n(v)];
    final first = hours.indexWhere((v) => v > 0);
    if (first < 0) return const [];
    return [
      for (var h = first; h <= hours.lastIndexWhere((v) => v > 0); h++) ('$h:00', hours[h]),
    ];
  }

  Widget _buildTotals(Map<String, dynamic> now, Map<String, dynamic> before) => _section(
        'مقارنة بالفترة السابقة',
        [
          for (final (key, label, money) in const [
            ('revenue', 'المبيعات', true),
            ('profit', 'الربح', true),
            ('invoices', 'عدد الفواتير', false),
            ('average_invoice', 'متوسط الفاتورة', true),
          ])
            _total(label, _n(now[key]), _n(before[key]), money: money),
        ],
      );

  Widget _total(String label, double now, double before, {required bool money}) {
    String text(double v) => money ? formatPrice(v) : formatQuantity(v);
    final change = before > 0 ? (now - before) / before * 100 : null;
    final up = (change ?? 0) >= 0;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final color = up
        ? (dark ? Colors.green.shade300 : Colors.green.shade800)
        : (dark ? Colors.red.shade300 : Colors.red.shade800);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 17)),
                Text('السابقة: ${text(before)}', style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
          if (change != null && change.round() != 0) ...[
            Icon(up ? Icons.arrow_upward : Icons.arrow_downward, size: 17, color: color),
            Text('${change.abs().toStringAsFixed(0)}%',
                style: TextStyle(fontWeight: FontWeight.bold, color: color)),
            const SizedBox(width: 12),
          ],
          Text(text(now), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }

  Widget _buildProducts(Map<String, dynamic> products) {
    String detail(Map<String, dynamic> p) => [
          if (_ranking != 'quantity') 'الكمية ${formatQuantity(_n(p['quantity']))}',
          if (_ranking != 'revenue') 'المبيعات ${formatPrice(_n(p['revenue']))}',
          if (_ranking != 'profit') 'الربح ${formatPrice(_n(p['profit']))}',
          if (p['missing_cost'] == true) 'بدون سعر شراء: الربح أقل من هذا',
        ].join('  •  ');
    return _section(
      'أفضل المنتجات',
      [
        for (final (i, p) in _list(products[_ranking]).indexed)
          _line(
            '${i + 1}. ${p['name']}',
            detail(p),
            _ranking == 'quantity'
                ? formatQuantity(_n(p['quantity']))
                : formatPrice(_n(p[_ranking])),
          ),
      ],
      header: SegmentedButton<String>(
        showSelectedIcon: false,
        segments: [
          for (final MapEntry(:key, :value) in _rankings.entries)
            ButtonSegment(value: key, label: Text(value, maxLines: 1)),
        ],
        selected: {_ranking},
        onSelectionChanged: (s) => setState(() => _ranking = s.single),
      ),
    );
  }

  Widget _buildRestock(Map<String, dynamic> data) => _section(
        'ينفد قريباً${_of(data['restock_count'])}',
        [
          for (final p in _list(data['restock']))
            _line(
              '${p['name']}',
              'المتبقي ${formatQuantity(_n(p['stock']))}  •  '
                  'اشترِ حوالي ${formatQuantity(_n(p['suggested']))}',
              _n(p['stock']) <= 0
                  ? 'نفد'
                  : _n(p['days_left']) < 1
                      ? 'أقل من يوم'
                      : '${formatQuantity(_n(p['days_left']))} يوم',
            ),
        ],
        empty: 'لا يوجد منتج ينفد قريباً',
      );

  Widget _buildCustomers(Map<String, dynamic> data) => _section(
        'أفضل الزبائن',
        [
          for (final (i, c) in _list(data['customers']).indexed)
            _line(
              '${i + 1}. ${c['name']}',
              'الفواتير ${formatQuantity(_n(c['invoices']))}  •  الربح ${formatPrice(_n(c['profit']))}'
                  '${_n(c['debt']) > 0 ? '  •  الدين ${formatPrice(_n(c['debt']))}' : ''}',
              formatPrice(_n(c['revenue'])),
            ),
        ],
        empty: 'لا توجد مبيعات لزبائن مسجلين',
      );

  Widget _buildIdle(Map<String, dynamic> data) => _section(
        'منتجات لا تُباع${_of(data['idle_count'])}',
        [
          for (final p in _list(data['idle']))
            _line(
              '${p['name']}',
              'الكمية ${formatQuantity(_n(p['stock']))}  •  '
                  '${p['last_sold'] == null ? 'لم يُبع بعد' : 'آخر بيع ${p['last_sold']}'}',
              formatPrice(_n(p['blocked'])),
            ),
        ],
        hint: 'أموال مجمدة: ${formatPrice(_n(data['idle_money']))}',
        empty: 'كل المنتجات الموجودة تُباع',
      );

  /// " (10 من 25)" when the list is cut.
  static String _of(Object? count) => _n(count) > 10 ? ' (10 من ${_n(count).toInt()})' : '';

  Widget _buildBars(String title, String hint, List<(String, double)> bars) {
    final max = bars.fold<double>(0, (m, b) => math.max(m, b.$2));
    return _section(
      title,
      [
        if (max > 0)
          for (final (label, value) in bars)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  SizedBox(width: 64, child: Text(label)),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: FractionallySizedBox(
                        widthFactor: (value / max).clamp(0.0, 1.0),
                        child: Container(
                          height: 16,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: const BorderRadiusDirectional.horizontal(
                                end: Radius.circular(4)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                      width: 100, child: Text(formatPrice(value), textAlign: TextAlign.end)),
                ],
              ),
            ),
      ],
      hint: hint,
    );
  }

  Widget _section(
    String title,
    List<Widget> lines, {
    Widget? header,
    String? hint,
    String empty = 'لا توجد مبيعات في هذه الفترة',
  }) =>
      Card(
        margin: const EdgeInsets.symmetric(vertical: 6),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              if (hint != null && lines.isNotEmpty) Text(hint),
              const SizedBox(height: 8),
              ?header,
              if (lines.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(empty, textAlign: TextAlign.center),
                )
              else
                ...lines,
            ],
          ),
        ),
      );

  Widget _line(String name, String detail, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                  Text(detail, style: const TextStyle(fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
          ],
        ),
      );
}

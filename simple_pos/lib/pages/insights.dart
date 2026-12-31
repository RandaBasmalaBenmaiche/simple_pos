import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:simple_pos/components/myAppBar.dart';
import 'package:simple_pos/components/period_selector.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/formatters/display_formatters.dart';
import 'package:simple_pos/services/reports/shop_insights.dart';
import 'package:simple_pos/services/sync/sync_service.dart';
import 'package:simple_pos/styles/my_colors.dart';

/// "تحليلات المتجر": best products, what to buy, what is stuck, best clients,
/// best days and hours. Shows profit, so it is only reached from the Private
/// Space.
class InsightsPage extends StatefulWidget {
  const InsightsPage({super.key});

  @override
  State<InsightsPage> createState() => _InsightsPageState();
}

class _InsightsPageState extends State<InsightsPage> {
  static const int _shortList = 10;
  static const _weekdayNames = [
    'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد',
  ];

  late final int _store = context.read<StoreCubit>().state;
  DateTimeRange _period = lastDaysRange(30);
  ProductRanking _ranking = ProductRanking.quantity;

  /// Titles of the sections showing all their lines.
  final Set<String> _expanded = {};

  ShopInsights? _insights;
  Object? _error;
  int _latest = 0;
  StreamSubscription<Set<String>>? _changes;
  Timer? _reload;

  @override
  void initState() {
    super.initState();
    _load();
    _changes = SyncService.instance.changes.listen((tables) {
      const used = {'invoices', 'invoice_items', 'stock', 'customers'};
      if (!tables.any(used.contains)) return;
      // One sale changes several tables: reload once.
      _reload?.cancel();
      _reload = Timer(const Duration(milliseconds: 500), _load);
    });
  }

  @override
  void dispose() {
    _changes?.cancel();
    _reload?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    final load = ++_latest;
    try {
      final insights = await ShopInsights.load(_store, _period);
      if (!mounted || load != _latest) return; // a newer period was chosen
      setState(() {
        _insights = insights;
        _error = null;
      });
    } catch (e) {
      if (mounted && load == _latest) setState(() => _error = e);
    }
  }

  void _setPeriod(DateTimeRange period) {
    setState(() {
      _period = period;
      _insights = null;
      _error = null;
    });
    _load();
  }

  static String _money(double v) => '${DisplayFormatters.price(v)} دج';

  static String _count(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    final insights = _insights;
    return Scaffold(
      appBar: const CustomPOSAppBar(showReturnButton: true, showTitle: false),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'تحليلات المتجر',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  // The selector's arrows are drawn for left-to-right.
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: PeriodSelector(period: _period, onChanged: _setPeriod),
                  ),
                  const SizedBox(height: 16),
                  if (_error != null)
                    Center(child: Text('حدث خطأ: $_error'))
                  else if (insights == null)
                    const Padding(
                      padding: EdgeInsets.all(48),
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else ...[
                    _buildTotals(insights),
                    const SizedBox(height: 16),
                    _buildSections(insights),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---- totals --------------------------------------------------------------

  Widget _buildTotals(ShopInsights insights) {
    final now = insights.totals;
    final before = insights.previous;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        _totalCard('المبيعات', _money(now.revenue), _money(before.revenue),
            changePercent(now.revenue, before.revenue)),
        _totalCard('الربح', _money(now.profit), _money(before.profit),
            changePercent(now.profit, before.profit)),
        _totalCard('عدد الفواتير', '${now.invoices}', '${before.invoices}',
            changePercent(now.invoices, before.invoices)),
        _totalCard('متوسط الفاتورة', _money(now.averageInvoice), _money(before.averageInvoice),
            changePercent(now.averageInvoice, before.averageInvoice)),
      ],
    );
  }

  Widget _totalCard(String label, String value, String before, double? change) {
    final up = (change ?? 0) >= 0;
    final color = up ? Colors.green.shade800 : Colors.red.shade800;
    return Container(
      constraints: const BoxConstraints(minWidth: 160),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: MyColors.secondColor(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          const SizedBox(height: 4),
          if (change != null && change.round() != 0)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(up ? Icons.arrow_upward : Icons.arrow_downward, size: 16, color: color),
                const SizedBox(width: 2),
                Text(
                  '${change.abs().toStringAsFixed(0)}%',
                  style: TextStyle(fontWeight: FontWeight.bold, color: color),
                ),
              ],
            ),
          Text(
            'الفترة السابقة: $before',
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // ---- sections ------------------------------------------------------------

  /// One column on a phone, two on a wide screen.
  Widget _buildSections(ShopInsights insights) {
    final sections = [
      _buildProducts(insights),
      _buildRestock(insights),
      _buildCustomers(insights),
      _buildIdle(insights),
      _buildWeekdays(insights),
      _buildHours(insights),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 900) return Column(children: sections);
        Widget column(int side) => Expanded(
              child: Column(
                children: [for (var i = side; i < sections.length; i += 2) sections[i]],
              ),
            );
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [column(0), const SizedBox(width: 16), column(1)],
        );
      },
    );
  }

  Widget _section({
    required String title,
    required IconData icon,
    required String empty,
    String? hint,
    Widget? header,
    required List<Widget> lines,
    bool limited = true,
  }) {
    final all = !limited || _expanded.contains(title);
    final shown = all ? lines : lines.take(_shortList).toList();
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: MyColors.mainColor(context)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            if (hint != null)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(hint, style: const TextStyle(fontSize: 13)),
              ),
            const SizedBox(height: 8),
            if (header != null) ...[header, const SizedBox(height: 8)],
            if (lines.isEmpty)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(empty, textAlign: TextAlign.center),
              )
            else
              ...shown,
            if (limited && lines.length > _shortList)
              TextButton(
                onPressed: () => setState(
                    () => all ? _expanded.remove(title) : _expanded.add(title)),
                child: Text(all ? 'عرض أقل' : 'عرض الكل (${lines.length})'),
              ),
          ],
        ),
      ),
    );
  }

  /// [name] and details on one side, the figure that matters on the other.
  Widget _line({
    int? rank,
    required String name,
    required String detail,
    required String value,
    String? warning,
    Color? valueColor,
  }) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            if (rank != null)
              SizedBox(
                width: 32,
                child: Text('$rank', style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  Text(detail, style: const TextStyle(fontSize: 13)),
                  if (warning != null)
                    Row(
                      children: [
                        Icon(Icons.warning_amber, size: 15, color: Colors.orange.shade900),
                        const SizedBox(width: 4),
                        Flexible(child: Text(warning, style: const TextStyle(fontSize: 13))),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              value,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: valueColor),
            ),
          ],
        ),
      );

  Widget _buildProducts(ShopInsights insights) {
    final products = insights.ranked(_ranking);
    return _section(
      title: 'أفضل المنتجات',
      icon: Icons.emoji_events,
      empty: 'لا توجد مبيعات في هذه الفترة',
      header: SegmentedButton<ProductRanking>(
        showSelectedIcon: false,
        segments: [
          for (final r in ProductRanking.values)
            ButtonSegment(value: r, label: Text(r.label, maxLines: 1)),
        ],
        selected: {_ranking},
        onSelectionChanged: (s) => setState(() => _ranking = s.single),
      ),
      lines: [
        for (final (i, p) in products.indexed)
          _line(
            rank: i + 1,
            name: p.name,
            detail: [
              if (_ranking != ProductRanking.quantity) 'الكمية ${_count(p.quantity)}',
              if (_ranking != ProductRanking.revenue) 'المبيعات ${_money(p.revenue)}',
              if (_ranking != ProductRanking.profit) 'الربح ${_money(p.profit)}',
              'الهامش ${p.margin.toStringAsFixed(0)}%',
            ].join('  •  '),
            value: _ranking == ProductRanking.quantity
                ? _count(p.quantity)
                : _money(p.by(_ranking)),
            warning: p.missingCost ? 'بدون سعر شراء: الربح أقل من هذا' : null,
          ),
      ],
    );
  }

  Widget _buildRestock(ShopInsights insights) => _section(
        title: 'ينفد قريباً',
        icon: Icons.shopping_cart_checkout,
        hint: 'حسب مبيعات آخر ${ShopInsights.salesWindow} يوماً. '
            'الكمية المقترحة تكفي ${ShopInsights.salesWindow} يوماً.',
        empty: 'لا يوجد منتج ينفد خلال ${ShopInsights.restockHorizon} يوماً',
        lines: [
          for (final p in insights.restock)
            _line(
              name: p.name,
              detail: 'المتبقي ${_count(p.stock)}  •  اشترِ حوالي ${p.suggested}',
              value: p.stock <= 0
                  ? 'نفد'
                  : p.daysLeft == 0
                      ? 'أقل من يوم'
                      : '${p.daysLeft} يوم',
              valueColor: p.daysLeft <= 3 ? Colors.red.shade800 : null,
            ),
        ],
      );

  Widget _buildIdle(ShopInsights insights) => _section(
        title: 'منتجات لا تُباع',
        icon: Icons.hourglass_disabled,
        hint: insights.idle.isEmpty ? null : 'أموال مجمدة: ${_money(insights.idleMoney)}',
        empty: 'كل المنتجات الموجودة في المخزن تُباع',
        lines: [
          for (final p in insights.idle)
            _line(
              name: p.name,
              detail: 'الكمية ${_count(p.stock)}  •  '
                  '${p.lastSold == null ? 'لم يُبع بعد' : 'آخر بيع ${isoDay(p.lastSold!)}'}',
              value: _money(p.blocked),
            ),
        ],
      );

  Widget _buildCustomers(ShopInsights insights) => _section(
        title: 'أفضل الزبائن',
        icon: Icons.people,
        empty: 'لا توجد مبيعات لزبائن مسجلين في هذه الفترة',
        lines: [
          for (final (i, c) in insights.customers.indexed)
            _line(
              rank: i + 1,
              name: c.name.isEmpty ? 'غير محدد' : c.name,
              detail: 'الفواتير ${c.invoices}  •  الربح ${_money(c.profit)}'
                  '${c.debt > 0 ? '  •  الدين الحالي ${_money(c.debt)}' : ''}',
              value: _money(c.revenue),
            ),
        ],
      );

  Widget _buildWeekdays(ShopInsights insights) {
    final max = insights.weekdays.fold<double>(0, (m, v) => math.max(m, v ?? 0));
    return _section(
      title: 'أفضل الأيام',
      icon: Icons.calendar_view_week,
      hint: 'متوسط مبيعات اليوم الواحد',
      empty: 'لا توجد مبيعات في هذه الفترة',
      limited: false,
      lines: [
        if (max > 0)
          for (var i = 0; i < 7; i++)
            if (insights.weekdays[i] case final value?) _bar(_weekdayNames[i], value, max),
      ],
    );
  }

  Widget _buildHours(ShopInsights insights) {
    final hours = insights.hours;
    final first = hours.indexWhere((v) => v > 0);
    final last = hours.lastIndexWhere((v) => v > 0);
    final max = hours.fold<double>(0, math.max);
    return _section(
      title: 'أفضل الساعات',
      icon: Icons.schedule,
      hint: 'مجموع المبيعات في كل ساعة',
      empty: 'لا توجد مبيعات في هذه الفترة',
      limited: false,
      lines: [
        if (first >= 0)
          for (var h = first; h <= last; h++) _bar('$h:00', hours[h], max),
      ],
    );
  }

  /// One color for every bar: the length says it all, the value is written.
  Widget _bar(String label, double value, double max) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(
          children: [
            SizedBox(width: 72, child: Text(label)),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: (value / max).clamp(0.0, 1.0),
                  child: Container(
                    height: 16,
                    decoration: BoxDecoration(
                      color: MyColors.mainColor(context),
                      borderRadius: const BorderRadiusDirectional.horizontal(
                        end: Radius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 120, child: Text(_money(value), textAlign: TextAlign.end)),
          ],
        ),
      );
}

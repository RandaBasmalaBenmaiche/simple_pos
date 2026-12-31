import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Today as a one-day range (local midnight to local midnight).
DateTimeRange todayRange() {
  final today = DateUtils.dateOnly(DateTime.now());
  return DateTimeRange(start: today, end: today);
}

/// The last [days] local days, today included.
DateTimeRange lastDaysRange(int days) {
  final today = DateUtils.dateOnly(DateTime.now());
  return DateTimeRange(
    start: DateTime(today.year, today.month, today.day - days + 1),
    end: today,
  );
}

/// Picks a period of whole local days: presets (today, yesterday, last 7
/// or 30 days, this month), a single day, or a custom range. The arrows move the
/// period by its own length (a day, a week...).
class PeriodSelector extends StatelessWidget {
  const PeriodSelector({
    super.key,
    required this.period,
    required this.onChanged,
  });

  /// Inclusive range of local days (times at midnight).
  final DateTimeRange period;
  final ValueChanged<DateTimeRange> onChanged;

  static final DateFormat _dayFormat = DateFormat('yyyy-MM-dd');

  DateTime get _today => DateUtils.dateOnly(DateTime.now());

  int get _lengthInDays => period.end.difference(period.start).inDays + 1;

  DateTimeRange _shifted(int days) {
    DateTime move(DateTime d) => DateTime(d.year, d.month, d.day + days);
    return DateTimeRange(start: move(period.start), end: move(period.end));
  }

  Map<String, DateTimeRange> _presets() {
    final today = _today;
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    return {
      'اليوم': DateTimeRange(start: today, end: today),
      'أمس': DateTimeRange(start: yesterday, end: yesterday),
      'آخر 7 أيام': DateTimeRange(
        start: DateTime(today.year, today.month, today.day - 6),
        end: today,
      ),
      'آخر 30 يوماً': lastDaysRange(30),
      'هذا الشهر': DateTimeRange(start: DateTime(today.year, today.month, 1), end: today),
    };
  }

  String get _label {
    final start = _dayFormat.format(period.start);
    if (DateUtils.isSameDay(period.start, period.end)) return start;
    return '$start ← ${_dayFormat.format(period.end)} ($_lengthInDays يوم)';
  }

  Future<void> _pickDay(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: period.end.isAfter(_today) ? _today : period.end,
      firstDate: DateTime(2000),
      lastDate: _today,
      helpText: 'اختر يوماً',
    );
    if (picked != null) onChanged(DateTimeRange(start: picked, end: picked));
  }

  Future<void> _pickRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: period.end.isAfter(_today)
          ? DateTimeRange(start: _today, end: _today)
          : period,
      firstDate: DateTime(2000),
      lastDate: _today,
      helpText: 'اختر فترة',
      saveText: 'تطبيق',
    );
    if (picked != null) {
      onChanged(DateTimeRange(
        start: DateUtils.dateOnly(picked.start),
        end: DateUtils.dateOnly(picked.end),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final presets = _presets();
    final atToday = !period.end.isBefore(_today);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: 'الفترة السابقة',
              icon: const Icon(Icons.chevron_left),
              onPressed: () => onChanged(_shifted(-_lengthInDays)),
            ),
            Expanded(
              child: Text(
                _label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              tooltip: 'الفترة التالية',
              icon: const Icon(Icons.chevron_right),
              onPressed: atToday ? null : () => onChanged(_shifted(_lengthInDays)),
            ),
          ],
        ),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          children: [
            for (final entry in presets.entries)
              ChoiceChip(
                label: Text(entry.key),
                visualDensity: VisualDensity.compact,
                selected: DateUtils.isSameDay(entry.value.start, period.start) &&
                    DateUtils.isSameDay(entry.value.end, period.end),
                onSelected: (_) => onChanged(entry.value),
              ),
            ActionChip(
              avatar: const Icon(Icons.today, size: 18),
              label: const Text('يوم'),
              visualDensity: VisualDensity.compact,
              onPressed: () => _pickDay(context),
            ),
            ActionChip(
              avatar: const Icon(Icons.date_range, size: 18),
              label: const Text('فترة'),
              visualDensity: VisualDensity.compact,
              onPressed: () => _pickRange(context),
            ),
          ],
        ),
      ],
    );
  }
}

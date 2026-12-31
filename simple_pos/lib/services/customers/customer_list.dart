import '../local_database/model/tabledebt.dart';

/// How the clients page is sorted.
enum CustomerSort {
  newest('الأحدث'),
  highestDebt('الأكثر ديناً'),

  /// Clients who owe money first: never paid, then oldest payment first.
  latePayers('الأكثر تأخراً في التسديد');

  const CustomerSort(this.label);
  final String label;
}

/// Date of each client's last payment (local client id → local time).
/// Typed debts are not payments.
Map<int, DateTime> lastPaymentDates(List<Map<String, dynamic>> payments) {
  final last = <int, DateTime>{};
  for (final payment in payments) {
    if (isTypedDebt(payment)) continue;
    final date = DateTime.tryParse(payment['payment_date']?.toString() ?? '')?.toLocal();
    final id = payment['customer_id'];
    if (date == null || id is! int) continue;
    final known = last[id];
    if (known == null || date.isAfter(known)) last[id] = date;
  }
  return last;
}

double customerDebt(Map<String, dynamic> customer) =>
    (customer['debt'] as num?)?.toDouble() ?? 0;

/// The clients to show, filtered then sorted. [query] matches name or phone.
List<Map<String, dynamic>> arrangeCustomers(
  List<Map<String, dynamic>> customers, {
  String query = '',
  bool onlyWithDebt = false,
  CustomerSort sort = CustomerSort.newest,
  Map<int, DateTime> lastPayments = const {},
}) {
  final q = query.trim().toLowerCase();
  final shown = [
    for (final customer in customers)
      if ((!onlyWithDebt || customerDebt(customer) > 0) &&
          (q.isEmpty ||
              customer['name'].toString().toLowerCase().contains(q) ||
              (customer['phone']?.toString().toLowerCase().contains(q) ?? false)))
        customer,
  ];
  int newest(Map<String, dynamic> a, Map<String, dynamic> b) =>
      (b['id'] as int).compareTo(a['id'] as int);
  int highest(Map<String, dynamic> a, Map<String, dynamic> b) {
    final byDebt = customerDebt(b).compareTo(customerDebt(a));
    return byDebt != 0 ? byDebt : newest(a, b);
  }

  int latest(Map<String, dynamic> a, Map<String, dynamic> b) {
    final owesA = customerDebt(a) > 0;
    final owesB = customerDebt(b) > 0;
    if (owesA != owesB) return owesA ? -1 : 1;
    final never = DateTime(0);
    final byDate = (lastPayments[a['id']] ?? never).compareTo(lastPayments[b['id']] ?? never);
    return byDate != 0 ? byDate : highest(a, b);
  }

  return shown
    ..sort(switch (sort) {
      CustomerSort.newest => newest,
      CustomerSort.highestDebt => highest,
      CustomerSort.latePayers => latest,
    });
}

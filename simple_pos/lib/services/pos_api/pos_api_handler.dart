import 'dart:collection';

import 'package:flutter/material.dart' show DateTimeRange;

import '../auth/private_space_pin.dart';
import '../customers/customer_code.dart';
import '../customers/customer_list.dart';
import '../customers/customer_statement.dart';
import '../local_database/model/tablecustomers.dart';
import '../local_database/model/tablestock.dart';
import '../reports/shop_insights.dart';
import '../transactions/customer_account_service.dart';
import '../utils/log.dart';
import 'pos_api_protocol.dart';

/// The open checkout page, as the POS API sees it. Methods throw
/// [PosApiException] to refuse (e.g. not found, insufficient stock, busy).
abstract class PosCheckout {
  /// Adds [quantity] of the product with barcode [code] to the cart.
  /// Returns `{name, price, cart_quantity, cart_total, cart}`.
  Future<Map<String, dynamic>> add(String code, int quantity);

  /// Removes the cart line [lineId]. Returns `{removed, cart}`; `removed` is
  /// false when the line was already gone.
  Future<Map<String, dynamic>> remove(String lineId);

  /// Sells the cart to [customer] (a customers row), who pays [paidAmount]
  /// now; the rest becomes debt. Refuses with `cart_changed` unless the cart
  /// is still at [cartVersion]. Returns `{total, paid, cart}`.
  Future<Map<String, dynamic>> checkout({
    required Map<String, dynamic> customer,
    required double paidAmount,
    required int cartVersion,
  });

  /// The cart: `{version, total, lines}` (see CheckoutCart.snapshot).
  Map<String, dynamic> cart();
}

/// Executes POS API requests against the local database. Transport-free (the
/// Realtime channel lives in PosApiServer), so it can be tested directly.
///
/// Requests come from other devices, so every input is validated, and a
/// repeated request id (a client retrying) returns the first answer instead
/// of running twice. Requests run one at a time, in arrival order, so
/// several scanners can't interleave a check and a write (e.g. two phones
/// creating the same barcode at once).
class PosApiHandler {
  PosApiHandler({
    required this.stationId,
    required this.label,
    required this.storeId,
    DStockTable? stockTable,
    DateTime Function() clock = DateTime.now,
  })  : _stock = stockTable ?? DStockTable(),
        _clock = clock;

  final String stationId;
  String label;
  int storeId;

  /// Set by the checkout page while it is open; null otherwise.
  PosCheckout? checkout;

  final DStockTable _stock;
  final DateTime Function() _clock;
  final DCustomersTable _customers = DCustomersTable();
  final CustomerAccountService _accounts = CustomerAccountService();

  static const int _rememberedRequests = 200;
  final LinkedHashMap<String, Future<Map<String, dynamic>>> _recent =
      LinkedHashMap();

  /// Completes when the previous request has finished.
  Future<void> _queue = Future.value();

  bool get checkoutOpen => checkout != null;

  Map<String, dynamic> get stationInfo => {
        'station_id': stationId,
        'label': label,
        'store_id': storeId,
        'checkout_open': checkoutOpen,
      };

  /// Answers [request] (`{id, type, payload, store_id?}`) with
  /// `{id, ok: true, data}` or `{id, ok: false, error_code, message}`.
  Future<Map<String, dynamic>> handle(Map<String, dynamic> request) {
    final id = request['id']?.toString() ?? '';
    if (id.isEmpty) {
      return Future.value(_error('', PosApiErrors.invalid, 'طلب بدون معرّف'));
    }
    final previous = _recent[id];
    if (previous != null) return previous;

    // _run never throws, so the queue can't get stuck on an error.
    final response = _queue.then((_) => _run(id, request));
    _queue = response;
    _recent[id] = response;
    while (_recent.length > _rememberedRequests) {
      _recent.remove(_recent.keys.first);
    }
    return response;
  }

  Future<Map<String, dynamic>> _run(String id, Map<String, dynamic> request) async {
    try {
      final requestStore = request['store_id'];
      if (requestStore != null && requestStore.toString() != storeId.toString()) {
        throw const PosApiException(PosApiErrors.wrongStore, 'هذه النقطة تعمل على متجر آخر');
      }
      final payload = request['payload'] is Map
          ? Map<String, dynamic>.from(request['payload'] as Map)
          : <String, dynamic>{};
      final data = await _dispatch(request['type']?.toString() ?? '', payload, id);
      return {'id': id, 'ok': true, 'data': data};
    } on PosApiException catch (e) {
      return _error(id, e.code, e.message);
    } on CustomerAccountException catch (e) {
      return _error(id, PosApiErrors.invalid, e.message);
    } catch (e, stack) {
      logDebug('POS API request $id failed: $e\n$stack');
      return _error(id, PosApiErrors.internal, 'حدث خطأ في نقطة البيع');
    }
  }

  Future<Map<String, dynamic>> _dispatch(
    String type,
    Map<String, dynamic> payload,
    String requestId,
  ) {
    switch (type) {
      case PosApiRequests.ping:
        return Future.value(stationInfo);
      case PosApiRequests.lookup:
        return _lookup(payload);
      case PosApiRequests.cartAdd:
        return _cartAdd(payload);
      case PosApiRequests.cartGet:
        return Future.value({'cart': _openCheckout().cart()});
      case PosApiRequests.cartRemove:
        return _cartRemove(payload);
      case PosApiRequests.cartCheckout:
        return _cartCheckout(payload);
      case PosApiRequests.customerLookup:
        return _customerLookup(payload);
      case PosApiRequests.customerSearch:
        return _customerSearch(payload);
      case PosApiRequests.customerAddDebt:
        return _customerAccount(payload, requestId, payment: false);
      case PosApiRequests.customerPay:
        return _customerAccount(payload, requestId, payment: true);
      case PosApiRequests.customerCreate:
        return _customerCreate(payload, requestId);
      case PosApiRequests.customerDebtors:
        return _customerDebtors(payload);
      case PosApiRequests.customerHistory:
        return _customerHistory(payload);
      case PosApiRequests.insights:
        return _insights(payload);
      case PosApiRequests.createProduct:
        return _createProduct(payload);
      case PosApiRequests.addStock:
        return _addStock(payload);
      case 'broadcast':
        // A client that sent the envelope unwrapped: the transport overwrote
        // its type (see wrapEnvelope). Old cached scanner pages do this.
        throw const PosApiException(
          PosApiErrors.invalid,
          'نسخة قديمة من الماسح: أعد تحميل صفحة الماسح على الهاتف',
        );
      default:
        throw PosApiException(PosApiErrors.unknownType, 'نوع طلب غير معروف: $type');
    }
  }

  Future<Map<String, dynamic>> _lookup(Map<String, dynamic> payload) async {
    final product = await _stock.getProductByCode(_code(payload), storeId);
    return {
      'found': product != null,
      if (product != null) 'product': publicProduct(product),
    };
  }

  PosCheckout _openCheckout() {
    final open = checkout;
    if (open == null) {
      throw const PosApiException(
        PosApiErrors.checkoutClosed,
        'صفحة البيع غير مفتوحة على نقطة البيع',
      );
    }
    return open;
  }

  Future<Map<String, dynamic>> _cartAdd(Map<String, dynamic> payload) {
    final open = _openCheckout();
    final quantity = _number(payload['quantity'], field: 'الكمية', fallback: 1);
    if (quantity < 1 || quantity != quantity.roundToDouble()) {
      throw const PosApiException(PosApiErrors.invalid, 'الكمية يجب أن تكون عدداً صحيحاً موجباً');
    }
    return open.add(_code(payload), quantity.toInt());
  }

  Future<Map<String, dynamic>> _cartRemove(Map<String, dynamic> payload) {
    final open = _openCheckout();
    final lineId = payload['line_id']?.toString().trim() ?? '';
    if (lineId.isEmpty) {
      throw const PosApiException(PosApiErrors.invalid, 'معرّف السطر مطلوب');
    }
    return open.remove(lineId);
  }

  Future<Map<String, dynamic>> _cartCheckout(Map<String, dynamic> payload) async {
    _openCheckout();
    final paid = _number(payload['paid_amount'], field: 'المبلغ المدفوع');
    if (paid < 0) {
      throw const PosApiException(PosApiErrors.invalid, 'المبلغ المدفوع غير صالح');
    }
    final version = _number(payload['cart_version'], field: 'نسخة السلة').toInt();
    final customer = await _customer(payload);
    // The page may have closed during the lookup.
    final result = await _openCheckout().checkout(
      customer: customer,
      paidAmount: paid,
      cartVersion: version,
    );
    return {...result, 'customer': publicCustomer(await _customer(payload))};
  }

  Future<Map<String, dynamic>> _customerLookup(Map<String, dynamic> payload) async {
    final found = await _customers.getCustomersByCode(_code(payload), storeId);
    if (found.length > 1) {
      throw const PosApiException(
        PosApiErrors.invalid,
        'هذا الكود مشترك بين أكثر من زبون: اختر الزبون بالاسم',
      );
    }
    return {
      'found': found.isNotEmpty,
      if (found.isNotEmpty) 'customer': publicCustomer(found.single),
    };
  }

  static const int _searchLimit = 20;

  /// Clients whose name or phone contains the query, or whose number it is.
  Future<Map<String, dynamic>> _customerSearch(Map<String, dynamic> payload) async {
    final query = payload['query']?.toString().trim().toLowerCase() ?? '';
    final number = int.tryParse(query);
    final matches = (await _customers.getCustomers(storeId)).where((customer) =>
        query.isEmpty ||
        (number != null && customer['id'] == number) ||
        customer['name'].toString().toLowerCase().contains(query) ||
        (customer['phone']?.toString().contains(query) ?? false));
    return {
      'customers': [for (final c in matches.take(_searchLimit)) publicCustomer(c)],
    };
  }

  static final RegExp _uuidPattern =
      RegExp(r'^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$', caseSensitive: false);

  /// Takes a payment, or adds a typed debt. The request id becomes the
  /// record's sync id, so a retry isn't counted twice even if this page was
  /// reloaded in between (which empties [_recent]).
  Future<Map<String, dynamic>> _customerAccount(
    Map<String, dynamic> payload,
    String requestId, {
    required bool payment,
  }) async {
    final amount = _number(payload['amount'], field: 'المبلغ');
    final customer = await _customer(payload);
    final recordId = _uuidPattern.hasMatch(requestId) ? requestId : null;
    if (payment) {
      await _accounts.recordDebtPayment(
        storeId: storeId,
        customer: customer,
        amount: amount,
        recordId: recordId,
        limitToDebt: true,
      );
    } else {
      await _accounts.recordDebtAddition(
        storeId: storeId,
        customer: customer,
        amount: amount,
        recordId: recordId,
      );
    }
    return {'customer': publicCustomer(await _customer(payload))};
  }

  Future<Map<String, dynamic>> _customer(Map<String, dynamic> payload) async {
    final id = payload['customer_id']?.toString() ?? '';
    final customer = id.isEmpty ? null : await _customers.getCustomerBySyncId(id, storeId);
    if (customer == null) {
      throw const PosApiException(PosApiErrors.notFound, 'الزبون غير موجود');
    }
    return customer;
  }

  /// A client as the phone sees it. `id` is the sync id, `number` the
  /// number this POS shows.
  static Map<String, dynamic> publicCustomer(Map<String, dynamic> customer) => {
        'id': customer['sync_id'],
        'number': customer['id'],
        'name': customer['name']?.toString() ?? '',
        'phone': customer['phone']?.toString() ?? '',
        'debt': (customer['debt'] as num?)?.toDouble() ?? 0,
        'code': customerCode(customer['sync_id'] as String?),
      };

  /// Creates a client. Like [_customerAccount], the request id becomes the
  /// sync id, so a retry can't create the client twice.
  Future<Map<String, dynamic>> _customerCreate(
    Map<String, dynamic> payload,
    String requestId,
  ) async {
    final name = payload['name']?.toString().trim() ?? '';
    if (name.isEmpty) {
      throw const PosApiException(PosApiErrors.invalid, 'اسم الزبون مطلوب');
    }
    final phone = payload['phone']?.toString().trim() ?? '';
    final debt = _number(payload['debt'], field: 'الدين', fallback: 0);
    if (debt < 0) {
      throw const PosApiException(PosApiErrors.invalid, 'الدين لا يمكن أن يكون سالباً');
    }
    final syncId = _uuidPattern.hasMatch(requestId) ? requestId.toLowerCase() : null;

    if (payload['allow_duplicate'] != true) {
      for (final customer in await _customers.getCustomers(storeId)) {
        final same = customer['name'].toString().trim().toLowerCase() == name.toLowerCase();
        // Itself, when this is a retry.
        if (same && (syncId == null || customer['sync_id'] != syncId)) {
          throw const PosApiException(PosApiErrors.alreadyExists, 'يوجد زبون بهذا الاسم');
        }
      }
    }

    final id = await _customers.insertCustomer(
      storeId: storeId,
      name: name,
      phone: phone,
      debt: debt,
      syncId: syncId,
    );
    final customer = id == null ? null : await _customers.getCustomerById(id);
    if (customer == null) {
      throw const PosApiException(PosApiErrors.internal, 'تعذر إنشاء الزبون');
    }
    return {'customer': publicCustomer(customer)};
  }

  /// Lists are sent in pages, to stay far below the Bluetooth message limit.
  static const int _debtorsPage = 50;
  static const int _historyPage = 30;

  /// Clients who owe money, highest debt first, and what all of them owe.
  Future<Map<String, dynamic>> _customerDebtors(Map<String, dynamic> payload) async {
    final offset = _offset(payload);
    final debtors = arrangeCustomers(
      await _customers.getCustomers(storeId),
      onlyWithDebt: true,
      sort: CustomerSort.highestDebt,
    );
    return {
      'total_debt': debtors.fold<double>(0, (sum, c) => sum + customerDebt(c)),
      'count': debtors.length,
      'customers': [
        for (final c in debtors.skip(offset).take(_debtorsPage)) publicCustomer(c),
      ],
    };
  }

  /// A client's purchases, payments and typed debts, newest first, each with
  /// the debt right after it.
  Future<Map<String, dynamic>> _customerHistory(Map<String, dynamic> payload) async {
    final offset = _offset(payload);
    final statement = await CustomerStatement.load(await _customer(payload));
    return {
      'count': statement.entries.length,
      'opening_balance': statement.openingBalance,
      'entries': [
        for (final entry in statement.entries.reversed.skip(offset).take(_historyPage))
          {
            'type': switch (entry.type) {
              StatementEntryType.purchase => 'purchase',
              StatementEntryType.payment => 'payment',
              StatementEntryType.addedDebt => 'added_debt',
            },
            'date': entry.date?.toUtc().toIso8601String(),
            'amount': entry.amount,
            'paid': entry.paid,
            'balance': entry.balance,
            'voided': entry.voided,
          },
      ],
    };
  }

  static int _offset(Map<String, dynamic> payload) {
    final offset = _number(payload['offset'], field: 'الموضع', fallback: 0);
    if (offset < 0) {
      throw const PosApiException(PosApiErrors.invalid, 'الموضع غير صالح');
    }
    return offset.toInt();
  }

  static const int _maxWrongPins = 5;
  static const Duration _pinLock = Duration(minutes: 1);
  int _wrongPins = 0;
  DateTime? _pinLockedUntil;

  /// The PIN is checked here, so the phone app doesn't contain it.
  void _checkPin(Object? pin) {
    final lockedUntil = _pinLockedUntil;
    if (lockedUntil != null && _clock().isBefore(lockedUntil)) {
      throw const PosApiException(
        PosApiErrors.pinLocked,
        'محاولات خاطئة كثيرة: انتظر دقيقة ثم أعد المحاولة',
      );
    }
    _pinLockedUntil = null;
    if (pin?.toString() == privateSpacePin) {
      _wrongPins = 0;
      return;
    }
    if (++_wrongPins >= _maxWrongPins) {
      _wrongPins = 0;
      _pinLockedUntil = _clock().add(_pinLock);
    }
    throw const PosApiException(PosApiErrors.wrongPin, 'كلمة المرور غير صحيحة');
  }

  /// A period longer than this is a mistake.
  static const int _maxInsightDays = 3700;

  Future<Map<String, dynamic>> _insights(Map<String, dynamic> payload) async {
    _checkPin(payload['pin']);
    final from = DateTime.tryParse(payload['from']?.toString() ?? '');
    final to = DateTime.tryParse(payload['to']?.toString() ?? '');
    if (from == null ||
        to == null ||
        to.isBefore(from) ||
        to.difference(from).inDays > _maxInsightDays) {
      throw const PosApiException(PosApiErrors.invalid, 'الفترة غير صالحة');
    }
    final insights = await ShopInsights.load(storeId, DateTimeRange(start: from, end: to));
    return insights.toJson();
  }

  Future<Map<String, dynamic>> _createProduct(Map<String, dynamic> payload) async {
    final name = payload['name']?.toString().trim() ?? '';
    if (name.isEmpty) {
      throw const PosApiException(PosApiErrors.invalid, 'اسم المنتج مطلوب');
    }
    final code = payload['code']?.toString().trim() ?? '';
    if (code.isNotEmpty && !RegExp(r'^[0-9A-Za-z\-]{1,64}$').hasMatch(code)) {
      throw const PosApiException(PosApiErrors.invalid, 'الكود غير صالح');
    }
    final price = _number(payload['price'], field: 'سعر البيع', fallback: 0);
    final buyingPrice = _number(payload['buying_price'], field: 'سعر الشراء', fallback: 0);
    final quantity = _number(payload['quantity'], field: 'الكمية', fallback: 0);
    final minStock = _number(payload['min_stock'], field: 'الحد الأدنى', fallback: 0);
    if (price < 0 || buyingPrice < 0 || quantity < 0 || minStock < 0) {
      throw const PosApiException(PosApiErrors.invalid, 'القيم لا يمكن أن تكون سالبة');
    }

    if (code.isNotEmpty) {
      final existing = await _stock.getProductByCode(code, storeId);
      if (existing != null) {
        throw PosApiException(
          PosApiErrors.alreadyExists,
          'يوجد منتج بهذا الكود: ${existing['productName']}',
        );
      }
    }

    final id = await _stock.insertProduct(
      storeId: storeId,
      name: name,
      price: _plain(price),
      buyingPrice: _plain(buyingPrice),
      codeBar: code,
      quantity: _plain(quantity),
      minStock: minStock.round(),
    );
    final product = id == null ? null : await _stock.getProductById(id);
    if (product == null) {
      throw const PosApiException(PosApiErrors.internal, 'تعذر إنشاء المنتج');
    }
    return {'product': publicProduct(product)};
  }

  Future<Map<String, dynamic>> _addStock(Map<String, dynamic> payload) async {
    final amount = _number(payload['quantity'], field: 'الكمية');
    if (amount <= 0) {
      throw const PosApiException(PosApiErrors.invalid, 'الكمية يجب أن تكون أكبر من صفر');
    }
    final product = await _stock.getProductByCode(_code(payload), storeId);
    if (product == null) {
      throw const PosApiException(PosApiErrors.notFound, 'المنتج غير موجود');
    }
    final id = product['id'] as int;
    final ok = await _stock.updateStockAndMinStock(id: id, addAmount: amount);
    final updated = ok ? await _stock.getProductById(id) : null;
    if (updated == null) {
      throw const PosApiException(PosApiErrors.internal, 'تعذر تحديث الكمية');
    }
    return {'product': publicProduct(updated)};
  }

  /// The fields of a product a client needs (no sync metadata).
  static Map<String, dynamic> publicProduct(Map<String, dynamic> product) {
    double number(Object? v) => double.tryParse(v?.toString() ?? '') ?? 0;
    return {
      'id': product['id'],
      'name': product['productName']?.toString() ?? '',
      'code': product['productCodeBar']?.toString() ?? '',
      'price': number(product['productPrice']),
      'buying_price': number(product['productBuyingPrice']),
      'quantity': number(product['productQuantity']),
      'min_stock': product['min_stock'] as int? ?? 0,
      'is_active': isProductActive(product),
    };
  }

  static String _code(Map<String, dynamic> payload) {
    final code = payload['code']?.toString().trim() ?? '';
    if (code.isEmpty) {
      throw const PosApiException(PosApiErrors.invalid, 'الكود مطلوب');
    }
    return code;
  }

  static double _number(Object? value, {required String field, double? fallback}) {
    if (value == null || value.toString().trim().isEmpty) {
      if (fallback != null) return fallback;
      throw PosApiException(PosApiErrors.invalid, '$field مطلوب');
    }
    final parsed = value is num
        ? value.toDouble()
        : double.tryParse(value.toString().trim().replaceAll(',', '.'));
    if (parsed == null || parsed.isNaN || parsed.isInfinite) {
      throw PosApiException(PosApiErrors.invalid, '$field غير صالح');
    }
    return parsed;
  }

  /// Numbers are stored as strings; whole numbers without ".0".
  static String _plain(double value) =>
      value == value.roundToDouble() ? value.toInt().toString() : value.toString();

  static Map<String, dynamic> _error(String id, String code, String message) => {
        'id': id,
        'ok': false,
        'error_code': code,
        'message': message,
      };
}

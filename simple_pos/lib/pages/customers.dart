import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:csv/csv.dart';
import 'package:flutter/foundation.dart';
import 'package:simple_pos/components/addCustomerDialog.dart';
import 'package:simple_pos/components/editCustomerDialog.dart';
import 'package:simple_pos/components/myAppBar.dart';
import 'package:simple_pos/components/customersTable.dart';
import 'package:simple_pos/components/payDebtDialog.dart';
import 'package:simple_pos/components/sellButton.dart';
import 'package:simple_pos/components/customer_card.dart';
import 'package:simple_pos/pages/customer_account.dart';
import 'package:simple_pos/services/customers/customer_list.dart';
import 'package:simple_pos/services/local_database/model/tabledebt.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/platform/download_text.dart';
import 'package:simple_pos/services/platform/file_text.dart';
import 'package:simple_pos/services/sync/sync_service.dart';
import 'package:simple_pos/services/transactions/customer_account_service.dart';
import 'package:simple_pos/styles/my_colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class POSPageCustomers extends StatefulWidget {
  const POSPageCustomers({Key? key}) : super(key: key);

  @override
  _POSPageCustomersState createState() => _POSPageCustomersState();
}

class _POSPageCustomersState extends State<POSPageCustomers> {
  List<Map<String, dynamic>> allCustomers = [];
  Map<int, DateTime> _lastPayments = {};
  final Set<int> _selected = {};
  CustomerSort _sort = CustomerSort.newest;
  bool _onlyWithDebt = false;
  TextEditingController searchController = TextEditingController();
  StreamSubscription<Set<String>>? _realtimeSub;
  final CustomerAccountService _customerAccountService =
      CustomerAccountService();

  @override
  void initState() {
    super.initState();
    final currentStoreId = BlocProvider.of<StoreCubit>(context, listen: false).state;
    _loadCustomers(currentStoreId);
    searchController.addListener(_onSearchChanged);
    _realtimeSub = SyncService.instance.changes.listen((tables) {
      if ((tables.contains('customers') || tables.contains('debt_payments')) &&
          mounted) {
        final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
        _loadCustomers(store);
      }
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    _realtimeSub?.cancel();
    searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCustomers(int store) async {
    final rawCustomers = await DCustomersTable().getCustomers(store);
    final payments = await DDebtPaymentsTable().getPaymentsByStore(store);
    if (!mounted) return;
    setState(() {
      allCustomers = rawCustomers;
      _lastPayments = lastPaymentDates(payments);
      final ids = {for (final c in rawCustomers) c['id']};
      _selected.removeWhere((id) => !ids.contains(id));
    });
  }

  void _onSearchChanged() => setState(() {});

  /// What the table shows: searched, filtered and sorted.
  List<Map<String, dynamic>> get customers => arrangeCustomers(
        allCustomers,
        query: searchController.text,
        onlyWithDebt: _onlyWithDebt,
        sort: _sort,
        lastPayments: _lastPayments,
      );

  Future<void> _printSelected(
    Future<void> Function(BuildContext, Iterable<Map<String, dynamic>>) printer,
  ) async {
    final chosen = allCustomers.where((c) => _selected.contains(c['id'])).toList();
    if (chosen.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اختر العملاء أولاً من المربعات في الجدول')),
      );
      return;
    }
    await printer(context, chosen);
  }

  // ================= Export Customers CSV =================
  Future<void> exportCustomersToCSV() async {
    List<List<dynamic>> rows = [
      ['Name', 'Phone', 'Debt']
    ];

    for (var customer in allCustomers) {
      rows.add([
        customer['name'],
        customer['phone'],
        customer['debt'],
      ]);
    }

    String csv = const ListToCsvConverter().convert(rows);

    if (kIsWeb) {
      await downloadTextFile('customers_export.csv', csv);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تنزيل ملف العملاء')),
      );
      return;
    }

    String? outputFile = await FilePicker.platform.saveFile(
      dialogTitle: 'اختر مكان حفظ الملف',
      fileName: 'customers_export.csv',
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (outputFile != null) {
      await writeTextFile(outputFile, csv);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم تصدير العملاء إلى $outputFile')),
      );
    }
  }

  // ================= Import Customers CSV =================
Future<void> importCustomersFromCSV(int storeId) async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
    withData: true,
  );

  if (result != null) {
    final picked = result.files.single;
    String? csvString;

    if (picked.bytes != null) {
      csvString = utf8.decode(picked.bytes!);
    } else if (picked.path != null) {
      csvString = await readTextFile(picked.path!);
    }

    if (csvString == null) return;

    List<List<dynamic>> rows =
        const CsvToListConverter().convert(csvString, eol: '\n');

    if (rows.isNotEmpty) {
      final customersTable = DCustomersTable();
      // أول صف فيه عناوين الأعمدة (Name, Phone, Debt)
      // Each insert only queues the row; the sync runs once after the loop
      // (scheduleSync is debounced), not once per customer as before.
      for (int i = 1; i < rows.length; i++) {
        final row = rows[i];
        if (row.length >= 3) {
          final name = row[0]?.toString() ?? '';
          final phone = row[1]?.toString() ?? '';
          final debt = double.tryParse(row[2].toString()) ?? 0.0;

          if (name.isNotEmpty) {
            await customersTable.insertCustomer(
              storeId: storeId,
              name: name,
              phone: phone,
              debt: debt,
            );
          }
        }
      }

      await _loadCustomers(storeId);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('✅ تم استيراد العملاء بنجاح')),
      );
    }
  }
}


  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreCubit>().state;
    final customers = this.customers;

    return Scaffold(
      appBar: const CustomPOSAppBar(showReturnButton: true, showTitle: false),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "ابحث بالاسم أو الهاتف",
                      filled: true,
                      fillColor: MyColors.secondColor(context),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.search, color: MyColors.mainColor(context)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Action Buttons
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  CustomActionButton(
                    text: "إضافة عميل",
                    onPressed: () {
                      showAddCustomerDialog(context, (name, phone , debt) async {
                        final id = await DCustomersTable().insertCustomer(
                          storeId: store,
                          name: name,
                          phone: phone,
                          debt: double.tryParse(debt) ?? 0,
                        );
                        await _loadCustomers(store);
                        return id;
                      }, showCardAfterCreate: true);
                    },
                  ),
                  const SizedBox(width: 10),
                  CustomActionButton(
                    text: "تصدير العملاء",
                    onPressed: () async {
                      await exportCustomersToCSV();
                    },
                  ),
                  const SizedBox(width: 10),
                  CustomActionButton(
                    text: "استراد العملاء",
                    onPressed: () async {
                      await importCustomersFromCSV(store);
                    },
                  ),
                  const SizedBox(width: 10),
                  CustomActionButton(
                    text: _selected.isEmpty
                        ? "طباعة البطاقات"
                        : "طباعة البطاقات (${_selected.length})",
                    onPressed: () => _printSelected(printCustomerCards),
                  ),
                  const SizedBox(width: 10),
                  CustomActionButton(
                    text: "طباعة الملصقات",
                    onPressed: () => _printSelected(printCustomerLabels),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (final sort in CustomerSort.values)
                  ChoiceChip(
                    label: Text(sort.label),
                    selected: _sort == sort,
                    onSelected: (_) => setState(() => _sort = sort),
                  ),
                FilterChip(
                  label: const Text("عليهم دين"),
                  selected: _onlyWithDebt,
                  onSelected: (value) => setState(() => _onlyWithDebt = value),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Customers Table
            Flexible(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: POSCustomersTable(
                  customers: customers,
                  onEdit: (int index) async{
                    final customer = customers[index];
                    await showEditCustomerDialog(context, customer, (name, phone) async {
                      await DCustomersTable().updateCustomer(
                        id: customer['id'],
                        name: name,
                        phone: phone,
                      );
                      await _loadCustomers(store);
                    });
                  },
                  onPayDebt: (index) async {
                    final customer = customers[index];
                    await showPayDebtDialog(context, customer,  "تسديد دين للعميل" , (amount) async {
                      await _customerAccountService.recordDebtPayment(
                        storeId: store,
                        customer: customer,
                        amount: amount,
                      );
                      await _loadCustomers(store);
                    });
                  },
                  selected: _selected,
                  onSelect: (id, selected) => setState(
                      () => selected ? _selected.add(id) : _selected.remove(id)),
                  lastPayments: _lastPayments,
                  onOpenAccount: (index) async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            CustomerAccountPage(customerId: customers[index]['id'] as int),
                      ),
                    );
                    await _loadCustomers(store);
                  },
                  onDelete: (index) async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("هل أنت متأكد؟", textAlign: TextAlign.center),
                          content: const Text("سيتم حذف هذا العميل نهائيًا!", textAlign: TextAlign.center),
                          actionsAlignment: MainAxisAlignment.center,
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(false),
                              child: const Text("إلغاء", style: TextStyle(color: Colors.grey)),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              onPressed: () => Navigator.of(context).pop(true),
                              child: const Text("حذف", style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        );
                      },
                    );

                    if (confirm == true) {
                      final customer = customers[index];
                      await DCustomersTable().deleteCustomer(customer['id']);

                      await _loadCustomers(store);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

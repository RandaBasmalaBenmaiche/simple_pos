import 'dart:async';
import 'package:flutter/material.dart';
import 'package:simple_pos/components/scrollArrowButtons.dart';
import 'package:simple_pos/components/myAppBar.dart';
import 'package:simple_pos/components/product_matching_dialog.dart';
import 'package:simple_pos/components/barcode_print.dart';
import 'package:simple_pos/components/period_selector.dart';
import 'package:simple_pos/components/product_selection_bar.dart';
import 'package:simple_pos/pages/insights.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/local_database/model/tablealiases.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/services/formatters/display_formatters.dart';
import 'package:simple_pos/services/reports/sales_report.dart';
import 'package:simple_pos/services/sync/sync_service.dart';
import 'package:simple_pos/services/utils/sort_utils.dart';
import 'package:simple_pos/styles/my_colors.dart';
import 'package:simple_pos/services/gemini_service.dart' deferred as gemini;
import 'package:simple_pos/services/pdf/pdf_documents.dart' deferred as pdf_documents;
import 'package:simple_pos/services/utils/image_downscale.dart' deferred as image_downscale;
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class POSPageOverview extends StatefulWidget {
  const POSPageOverview({Key? key}) : super(key: key);

  @override
  _POSPageOverviewState createState() => _POSPageOverviewState();
}

class _POSPageOverviewState extends State<POSPageOverview> {
  List<Map<String, dynamic>> products = [];
  List<Map<String, dynamic>> allProducts = [];
  /// Current outstanding debt of every customer of the store (not tied to
  /// the selected period).
  double totalDebts = 0;
  final ScrollController _scrollController = ScrollController();
  StreamSubscription<Set<String>>? _realtimeSub;
  StreamSubscription<ImportState>? _importSub;

  /// The period every figure of the page refers to (whole local days).
  DateTimeRange _period = todayRange();

  /// Report for [_reportKey] (store + period), reused across rebuilds.
  Future<SalesReport>? _report;
  String? _reportKey;

  TextEditingController searchController = TextEditingController();
  TextEditingController applyAllController = TextEditingController();
  bool _showSalesReport = false;
  SortMode _sortMode = SortMode.latin;
  SortOrder _sortOrder = SortOrder.ascending;
  final Set<int> _selectedProductIds = {};

  @override
  void initState() {
    super.initState();
    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
    _loadData(store);
    searchController.addListener(_onSearchChanged);
    _listenToImportStatus();
    _realtimeSub = SyncService.instance.changes.listen((tables) {
      if ((tables.contains('stock') ||
              tables.contains('customers') ||
              tables.contains('invoices') ||
              tables.contains('invoice_items') ||
              tables.contains('debt_payments')) &&
          mounted) {
        final currentStore =
            BlocProvider.of<StoreCubit>(context, listen: false).state;
        _loadData(currentStore);
      }
    });
  }

  void _listenToImportStatus() {
    _importSub = context.read<ImportCubit>().stream.listen((state) {
      if (state.status == ImportStatus.success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('تم استيراد ${state.importedCount} منتج بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
        final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
        _loadData(store);
      } else if (state.status == ImportStatus.failure && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('حدث خطأ أثناء الاستيراد: ${state.errorMessage}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    _realtimeSub?.cancel();
    _importSub?.cancel();
    _scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<void> _scrollBy(double delta) async {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    final target =
        (position.pixels + delta).clamp(position.minScrollExtent, position.maxScrollExtent);
    await _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  Future<void> _loadData(int store) async {
    if (!mounted) return;
    final rawProducts = await DStockTable().getProductsByStore(store);

    final loadedProducts = rawProducts.map((item) {
      return {
        ...item,
        'productName': item['productName'] ?? 'غير محدد',
        'productCodeBar': item['productCodeBar'] ?? '-',
        'productQuantity': item['productQuantity'] ?? 0,
        'productPrice': item['productPrice'] ?? 0,
        'productBuyingPrice': item['productBuyingPrice'] ?? 0,
      };
    }).toList();

    final customerTable = DCustomersTable();
    final customers = await customerTable.getCustomers(store);

    double debts = 0;
    for (var cust in customers) {
      debts += double.tryParse(cust['debt']?.toString() ?? '0') ?? 0;
    }

    if (!mounted) return;
    setState(() {
      allProducts = loadedProducts;
      products = sortProducts(allProducts, _sortMode, order: _sortOrder);
      // Forget checks on products that no longer exist in this store.
      _selectedProductIds.retainAll(allProducts.map((p) => p['id'] as int));
      totalDebts = debts;
      // Sales may have changed too: recompute the report on next build.
      _report = null;
    });
  }

  void _toggleSortMode() {
    setState(() {
      _sortMode = _sortMode == SortMode.latin ? SortMode.arabic : SortMode.latin;
      _sortOrder = SortOrder.ascending; // Reset to ascending when changing mode
      products = sortProducts(allProducts, _sortMode, order: _sortOrder);
    });
  }

  void _toggleSortOrder() {
    setState(() {
      _sortOrder = _sortOrder == SortOrder.ascending ? SortOrder.descending : SortOrder.ascending;
      products = sortProducts(allProducts, _sortMode, order: _sortOrder);
    });
  }

  void _onSearchChanged() {
    final query = searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        products = sortProducts(allProducts, _sortMode, order: _sortOrder);
      });
      return;
    }

    final filtered = allProducts.where((item) {
      final name = (item['productName'] ?? '').toString().toLowerCase();
      final code = (item['productCodeBar'] ?? '').toString().toLowerCase();
      return name.contains(query) || code.contains(query);
    }).toList();

    setState(() {
      products = sortProducts(filtered, _sortMode, order: _sortOrder);
    });
  }

  /// The report for [_period] in [storeId], computed once and reused until
  /// the period, the store, or the data changes.
  Future<SalesReport> _reportFor(int storeId) {
    final key = '$storeId|${_period.start}|${_period.end}';
    final cached = _report;
    if (cached != null && _reportKey == key) return cached;
    _reportKey = key;
    return _report = SalesReportService.load(storeId, _period);
  }

  void _setPeriod(DateTimeRange period) {
    setState(() => _period = SalesReportService.wholeDays(period));
  }


  Color _getProductPastelColor(Map<String, dynamic> product) {
    if (!isProductActive(product)) return Colors.grey.shade300;
    final stock = double.tryParse(product['productQuantity']?.toString() ?? '0') ?? 0;
    final minStock = double.tryParse(product['min_stock']?.toString() ?? '0') ?? 0;

    if (stock <= 0) {
      return const Color(0xFFFFCDD2); // Pastel Red
    } else if (stock <= minStock) {
      return const Color(0xFFFFF9C4); // Pastel Yellow
    } else {
      return const Color(0xFFC8E6C9); // Pastel Green
    }
  }

  Future<void> _applyAllMinStock(int store) async {
    final valueText = applyAllController.text;
    final minStock = int.tryParse(valueText);

    if (minStock == null || minStock < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال رقم صحيح غير سالب')),
      );
      return;
    }

    // One transaction for every product (it used to be one write, sync and
    // re-read per product).
    await DStockTable().updateMinStockForStore(store, minStock);

    await _loadData(store);
    applyAllController.clear();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم تحديث الحد الأدنى لجميع المنتجات')),
    );
  }

  /// Lists the names the AI import has learned (alias → product) so a wrong
  /// link can be removed; otherwise it would mismatch on every future import.
  Future<void> _showSavedAliasesDialog() async {
    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
    final aliasTable = DAliasesTable();
    var aliases = await aliasTable.getAliasesByStore(store);
    if (!mounted) return;

    final productNames = {
      for (final p in allProducts) p['id'] as int: (p['productName'] ?? '').toString(),
    };

    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text("الأسماء المحفوظة"),
          content: SizedBox(
            width: 480,
            child: aliases.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      "لا توجد أسماء محفوظة بعد. تُحفظ تلقائياً عند ربط منتج من صورة بمنتج موجود.",
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    itemCount: aliases.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, index) {
                      final alias = aliases[index];
                      final productName =
                          productNames[alias['product_id']] ?? 'منتج محذوف';
                      return ListTile(
                        key: ValueKey(alias['id']),
                        title: Text(alias['alias_name'].toString()),
                        subtitle: Text("← $productName"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                          tooltip: "حذف",
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                              context: dialogContext,
                              builder: (confirmContext) => AlertDialog(
                                title: const Text("حذف الاسم المحفوظ؟"),
                                content: Text(
                                  "لن يُربط \"${alias['alias_name']}\" تلقائياً بـ \"$productName\" في الاستيراد القادم.",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(confirmContext, false),
                                    child: const Text("إلغاء"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () => Navigator.pop(confirmContext, true),
                                    child: const Text("حذف"),
                                  ),
                                ],
                              ),
                            );
                            if (confirm != true) return;

                            final ok = await aliasTable.deleteAlias(alias['id'] as int);
                            final refreshed = await aliasTable.getAliasesByStore(store);
                            setDialogState(() => aliases = refreshed);
                            if (!ok && dialogContext.mounted) {
                              ScaffoldMessenger.of(dialogContext).showSnackBar(
                                const SnackBar(content: Text("تعذر حذف الاسم")),
                              );
                            }
                          },
                        ),
                      );
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("إغلاق"),
            ),
          ],
        ),
      ),
    );
  }

  void _toggleProductSelection(int id) {
    setState(() {
      if (_selectedProductIds.contains(id)) {
        _selectedProductIds.remove(id);
      } else {
        _selectedProductIds.add(id);
      }
    });
  }

  Future<void> _printSelectedBarcodes() {
    return printBarcodesFor(
      context,
      allProducts.where((p) => _selectedProductIds.contains(p['id'] as int)),
    );
  }

  Future<void> _setProductActive(int id, bool active) async {
    await DStockTable().setActive(id, active);
    await _loadData(_currentStore);
  }

  Future<void> _setSelectedActive(bool active) async {
    final changed =
        await DStockTable().setActiveForMany(_selectedProductIds.toSet(), active);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(active ? 'تم تفعيل $changed منتج' : 'تم تعطيل $changed منتج'),
    ));
    await _loadData(_currentStore);
  }

  Future<void> _exportLowStockPdf(int store) async {
    final options = <String, String>{
      'low': 'المنتجات ذات المخزون المنخفض',
      'out': 'المنتجات المنتهية',
      'yellow': 'المنتجات ذات المخزون المنخفض فقط',
    };

    final selection = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تصدير تقرير المخزون", textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(options['low']!),
              subtitle: const Text("المنتجات الصفراء والحمراء"),
              onTap: () => Navigator.pop(context, 'low'),
            ),
            ListTile(
              title: Text(options['yellow']!),
              subtitle: const Text("المنتجات الصفراء فقط"),
              onTap: () => Navigator.pop(context, 'yellow'),
            ),
            ListTile(
              title: Text(options['out']!),
              subtitle: const Text("المنتجات الحمراء فقط"),
              onTap: () => Navigator.pop(context, 'out'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
        ],
      ),
    );

    if (selection == null) return;

    // The page already holds this store's products; no need to read them
    // again. Disabled products are not restocked, so they never appear here.
    final filtered = allProducts.where((item) {
      if (!isProductActive(item)) return false;
      final stockStr = item['productQuantity']?.toString() ?? '0';
      final minStockStr = item['min_stock']?.toString() ?? '0';

      final stock = double.tryParse(stockStr) ?? 0.0;
      final minStock = double.tryParse(minStockStr) ?? 0.0;

      if (selection == 'out') {
        return stock <= 0;
      } else if (selection == 'yellow') {
        return stock > 0 && stock <= minStock;
      } else if (selection == 'low') {
        return stock <= minStock;
      }

      return false;
    }).toList();

    if (filtered.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('لا توجد منتجات تطابق هذا الشرط ($selection) - العدد: 0')),
      );
      return;
    }

    await pdf_documents.loadLibrary();
    await pdf_documents.printStockReport(
      title: options[selection]!,
      rows: [
        for (final product in filtered)
          (
            name: product['productName']?.toString() ?? '',
            quantity: product['productQuantity']?.toString() ?? '0',
          ),
      ],
    );
  }

  Future<void> _editProductDetails(Map<String, dynamic> product) async {
    final buyingController =
        TextEditingController(text: (product['productBuyingPrice'] ?? 0).toString());
    final sellingController =
        TextEditingController(text: (product['productPrice'] ?? 0).toString());
    final minStockController =
        TextEditingController(text: (product['min_stock'] ?? 0).toString());
    final barcodeController =
        TextEditingController(text: (product['productCodeBar'] ?? '').toString());
    final printCountController = TextEditingController();

    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;

    final buyingFocusNode = FocusNode();
    final sellingFocusNode = FocusNode();
    final minStockFocusNode = FocusNode();

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            Future<void> printBarcodes(BuildContext context) async {
              final String code = barcodeController.text;
              final String productName = product['productName']?.toString() ?? 'منتج';
              final int count = int.tryParse(printCountController.text) ?? 0;

              if (code.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("الرجاء إدخال كود المنتج")));
                return;
              }

              if (code.length != 13 || !RegExp(r'^\d+$').hasMatch(code)) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("كود المنتج يجب أن يتكون من 13 رقماً بالضبط ليكون بصيغة EAN 13")));
                return;
              }

              if (count <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("الرجاء إدخال عدد الأكواد المراد طباعتها")));
                return;
              }

              await pdf_documents.loadLibrary();
              await pdf_documents.printBarcodeLabels(
                List.filled(count, (name: productName, code: code)),
              );
            }

            return AlertDialog(
              title: Text("تعديل ${product['productName'] ?? 'غير محدد'}"),
              content: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 500),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: barcodeController,
                              decoration: const InputDecoration(labelText: "كود المنتج"),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.refresh),
                            onPressed: () async {
                              final productsList = await DStockTable().getProductsByStore(store);
                              setState(() {
                                int maxCode = 0;
                                for (var p in productsList) {
                                  final codeStr = p['productCodeBar']?.toString() ?? '';
                                  if (codeStr.length >= 12 && codeStr.length <= 13) {
                                    final baseCode = codeStr.substring(0, 12);
                                    final c = int.tryParse(baseCode) ?? 0;
                                    if (c > maxCode) maxCode = c;
                                  }
                                }
                                // Start from 200,000,000,000 to avoid leading zeros and look natural
                                const int minEanBase = 200000000000;
                                int nextCode = (maxCode < minEanBase) ? minEanBase : maxCode + 1;

                                if (nextCode > 999999999999) {
                                  nextCode = minEanBase;
                                }
                                String base = nextCode.toString().padLeft(12, '0');
                                barcodeController.text = base + DisplayFormatters.calculateEan13Checksum(base);
                              });
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () {
                              Clipboard.setData(ClipboardData(text: barcodeController.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("تم نسخ الكود")),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: buyingController,
                        focusNode: buyingFocusNode,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "سعر الشراء"),
                        textInputAction: TextInputAction.next,
                        onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(sellingFocusNode);
                        },
                      ),
                      TextField(
                        controller: sellingController,
                        focusNode: sellingFocusNode,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "سعر البيع"),
                        textInputAction: TextInputAction.next,
                        onSubmitted: (_) {
                          FocusScope.of(context).requestFocus(minStockFocusNode);
                        },
                      ),
                      TextField(
                        controller: minStockController,
                        focusNode: minStockFocusNode,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "الحد الأدنى للمخزون"),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) async {
                          double newBuying =
                              double.tryParse(buyingController.text) ?? 0;
                          double newSelling =
                              double.tryParse(sellingController.text) ?? 0;
                          int newMinStock =
                              int.tryParse(minStockController.text) ?? 0;
                          final newCode = barcodeController.text;

                          final stockTable = DStockTable();
                          bool success = false;
                          final productId = product['id'] as int?;

                          if (productId != null) {
                            success = await stockTable.updateProductById(
                              id: productId,
                              newBuyingPrice: newBuying.toString(),
                              newPrice: newSelling.toString(),
                              newMinStock: newMinStock,
                            );
                            if (success && newCode != (product['productCodeBar'] ?? '')) {
                              await stockTable.updateProductById(
                                id: productId,
                                newCodeBar: newCode,
                              );
                            }
                          }

                          if (!success) {
                            success = await stockTable.updateProductPrices(
                              codeBar: product['productCodeBar'] ?? '',
                              storeId: store,
                              newBuyingPrice: newBuying,
                              newSellingPrice: newSelling,
                            );
                          }

                          if (context.mounted) {
                            Navigator.pop(context);
                            _loadData(store);
                          }
                        },
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: printCountController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: "عدد الأكواد للطباعة"),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueGrey,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () => printBarcodes(context),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Text("حفظ PDF طباعة",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("إلغاء")),
                ElevatedButton(
                    onPressed: () async {
                      double newBuying =
                          double.tryParse(buyingController.text) ?? 0;
                      double newSelling =
                          double.tryParse(sellingController.text) ?? 0;
                      int newMinStock =
                          int.tryParse(minStockController.text) ?? 0;
                      final newCode = barcodeController.text;

                      final stockTable = DStockTable();
                      bool success = false;
                      final productId = product['id'] as int?;

                      if (productId != null) {
                        success = await stockTable.updateProductById(
                          id: productId,
                          newBuyingPrice: newBuying.toString(),
                          newPrice: newSelling.toString(),
                          newMinStock: newMinStock,
                        );
                        if (success && newCode != (product['productCodeBar'] ?? '')) {
                          await stockTable.updateProductById(
                            id: productId,
                            newCodeBar: newCode,
                          );
                        }
                      }

                      if (!success) {
                        success = await stockTable.updateProductPrices(
                          codeBar: product['productCodeBar'] ?? '',
                          storeId: store,
                          newBuyingPrice: newBuying,
                          newSellingPrice: newSelling,
                        );
                      }

                      if (context.mounted) {
                        Navigator.pop(context);
                        _loadData(store);
                      }
                    },
                    child: const Text("حفظ")),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _addProductFromImage() async {
    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );

    if (result == null || result.files.single.bytes == null) {
      return;
    }

    final picked = result.files.single;
    final bytes = picked.bytes!;

    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const AlertDialog(
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text("جاري تحليل الصورة واستخراج المنتجات..."),
            ],
          ),
        ),
      );

      await Future.wait([gemini.loadLibrary(), image_downscale.loadLibrary()]);
      final upload = await image_downscale.downscaleForUpload(
        bytes,
        originalMimeType: image_downscale.mimeTypeForExtension(picked.extension),
      );
      final extracted = await gemini.GeminiService.instance.extractProductsFromImage(
        upload.bytes,
        mimeType: upload.mimeType,
      );
      if (context.mounted) Navigator.pop(context);

      if (extracted.isEmpty) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("لم يتم العثور على منتجات في الصورة")),
          );
        }
        return;
      }

      final success = await showDialog<bool>(
        context: context,
        builder: (context) => ProductMatchingDialog(
          extractedProducts: extracted,
          storeId: store,
        ),
      );

      if (success == true) {
        await _loadData(store);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("تم استيراد المنتجات بنجاح")),
          );
        }
      }
    } catch (e) {
      if (context.mounted) Navigator.pop(context);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("حدث خطأ أثناء التحليل: $e")),
        );
      }
    }
  }



  // ---------------------------------------------------------------------------
  // Layout. The wide (sidebar) and narrow (stacked) layouts are built from
  // these shared sections. They used to be two separately maintained copies,
  // and the narrow one had no way to open the daily sales view.
  // ---------------------------------------------------------------------------

  int get _currentStore => BlocProvider.of<StoreCubit>(context, listen: false).state;

  Widget _buildSearchField(BuildContext context) {
    return TextField(
      controller: searchController,
      decoration: InputDecoration(
        hintText: "ابحث بالمنتج أو الكود",
        filled: true,
        fillColor: MyColors.secondColor(context),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(Icons.search, color: MyColors.mainColor(context)),
      ),
    );
  }

  /// The period's figures, plus the current outstanding debt.
  Widget _buildTotalsRow() {
    return FutureBuilder<SalesReport>(
      future: _reportFor(_currentStore),
      builder: (context, snapshot) {
        final report = snapshot.hasError ? null : snapshot.data;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _buildTotalCard("رقم الأعمال", report?.revenue,
                icon: Icons.point_of_sale, color: Colors.blue),
            _buildTotalCard("الربح الصافي", report?.profit,
                icon: Icons.trending_up, color: Colors.green),
            _buildTotalCard("الديون الجديدة", report?.newDebt,
                icon: Icons.person_add_alt_1, color: Colors.orange),
            _buildTotalCard("المدفوعات المستلمة", report?.debtPaid,
                icon: Icons.payments, color: Colors.teal),
            _buildTotalCard("إجمالي الديون الحالية", totalDebts,
                icon: Icons.account_balance_wallet,
                color: Colors.red,
                hint: "كل الزبائن، الآن"),
          ],
        );
      },
    );
  }

  /// The period picker, framed (used in the narrow layout).
  Widget _buildPeriodCard() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: PeriodSelector(period: _period, onChanged: _setPeriod),
    );
  }

  /// Scroll arrows, selection bar and the product list (fills the rest of
  /// the column).
  List<Widget> _buildProductListSection() {
    return [
      ScrollArrowButtons(
        onScrollUp: () => _scrollBy(-220),
        onScrollDown: () => _scrollBy(220),
      ),
      const SizedBox(height: 10),
      _buildSelectionBar(),
      Expanded(
        child: ListView.builder(
          controller: _scrollController,
          itemCount: products.length,
          itemBuilder: (context, index) => _buildProductCard(products[index]),
        ),
      ),
    ];
  }

  Widget _buildSortButtons(BuildContext context, {required bool wide}) {
    final style = wide
        ? null
        : ElevatedButton.styleFrom(
            backgroundColor: MyColors.mainColor(context),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          );
    final textStyle = wide
        ? const TextStyle(fontSize: 12)
        : const TextStyle(fontWeight: FontWeight.bold);

    final modeButton = ElevatedButton.icon(
      onPressed: _toggleSortMode,
      icon: Icon(
        _sortMode == SortMode.latin ? Icons.sort : Icons.sort_outlined,
        size: wide ? 18 : null,
      ),
      label: Text(
        wide
            ? (_sortMode == SortMode.latin ? "A-Z" : "عربي")
            : (_sortMode == SortMode.latin ? "A-Z ↔️ العربية" : "العربية ↔️ A-Z"),
        style: textStyle,
      ),
      style: style,
    );
    final orderButton = ElevatedButton.icon(
      onPressed: _toggleSortOrder,
      icon: Icon(
        _sortOrder == SortOrder.ascending ? Icons.arrow_upward : Icons.arrow_downward,
        size: wide ? 18 : null,
      ),
      label: Text(
        wide
            ? (_sortOrder == SortOrder.ascending ? "تصاعدي" : "تنازلي")
            : (_sortOrder == SortOrder.ascending ? "تصاعدي ↑" : "تنازلي ↓"),
        style: textStyle,
      ),
      style: style,
    );

    if (wide) {
      return Row(
        children: [
          Expanded(child: modeButton),
          const SizedBox(width: 10),
          Expanded(child: orderButton),
        ],
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [modeButton, const SizedBox(width: 10), orderButton],
    );
  }

  /// Min-stock for all, low-stock PDF, AI image import, saved names and the
  /// daily sales view.
  Widget _buildStockActions(BuildContext context, {required bool wide}) {
    final double? iconSize = wide ? 18 : null;

    Widget fullWidth(Widget child) => SizedBox(width: double.infinity, child: child);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: wide ? Colors.white : Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        children: [
          if (wide) ...[
            TextField(
              controller: applyAllController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "الحد الأدنى للكل",
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            fullWidth(
              ElevatedButton(
                onPressed: () => _applyAllMinStock(_currentStore),
                child: const Text("تطبيق على الكل"),
              ),
            ),
          ] else
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: applyAllController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "الحد الأدنى للكل",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _applyAllMinStock(_currentStore),
                  child: const Text("تطبيق"),
                ),
              ],
            ),
          const SizedBox(height: 10),
          fullWidth(
            ElevatedButton.icon(
              onPressed: () => _exportLowStockPdf(_currentStore),
              icon: Icon(Icons.picture_as_pdf, size: iconSize),
              label: Text(wide ? "تصدير PDF" : "تصدير تقرير المخزون"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          fullWidth(
            ElevatedButton.icon(
              onPressed: () => _addProductFromImage(),
              icon: Icon(Icons.image_search, size: iconSize),
              label: const Text("اضف منتجات من صورة"),
              style: ElevatedButton.styleFrom(
                backgroundColor: MyColors.mainColor(context),
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          fullWidth(
            OutlinedButton.icon(
              onPressed: _showSavedAliasesDialog,
              icon: Icon(Icons.link, size: iconSize),
              label: const Text("الأسماء المحفوظة"),
            ),
          ),
          const SizedBox(height: 10),
          fullWidth(
            ElevatedButton.icon(
              onPressed: () => setState(() => _showSalesReport = true),
              icon: Icon(Icons.analytics, size: iconSize),
              label: const Text("تقرير المبيعات"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 10),
          fullWidth(
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const InsightsPage()),
              ),
              icon: Icon(Icons.insights, size: iconSize),
              label: const Text("تحليلات المتجر"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade700,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 300,
      color: Colors.grey[50],
      // Scrolls when the window is too short to show every control.
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "لوحة التحكم",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text("الفترة", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          PeriodSelector(period: _period, onChanged: _setPeriod),
          const SizedBox(height: 20),
          const Text("ترتيب المنتجات", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildSortButtons(context, wide: true),
          const SizedBox(height: 20),
          const Text("إدارة المخزون", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildStockActions(context, wide: true),
        ],
        ),
      ),
    );
  }

  /// Sales report for [_period]: totals, a per-day table when the period is
  /// longer than one day, and sales per product.
  Widget _buildSalesReportView(BuildContext context) {
    return FutureBuilder<SalesReport>(
      future: _reportFor(_currentStore),
      builder: (context, snapshot) {
        final report = snapshot.hasError ? null : snapshot.data;
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () => setState(() => _showSalesReport = false),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text("العودة"),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    "تقرير المبيعات",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildPeriodCard(),
            const SizedBox(height: 16),
            if (snapshot.hasError)
              Center(child: Text("حدث خطأ: ${snapshot.error}"))
            else if (report == null)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              )
            else ...[
              _buildReportSummary(report),
              if (!report.isSingleDay) ...[
                const SizedBox(height: 20),
                _buildReportSectionTitle("حسب اليوم"),
                _buildDaysTable(report),
              ],
              const SizedBox(height: 20),
              _buildReportSectionTitle("حسب المنتج"),
              if (report.products.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(Icons.info_outline, size: 48, color: Colors.grey),
                      SizedBox(height: 12),
                      Text(
                        "لا توجد مبيعات في هذه الفترة",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              else
                _buildProductsSalesTable(report),
            ],
          ],
        );
      },
    );
  }

  Widget _buildReportSummary(SalesReport report) {
    final margin = report.revenue > 0 ? report.profit / report.revenue * 100 : 0.0;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        _buildTotalCard("رقم الأعمال", report.revenue,
            icon: Icons.point_of_sale, color: Colors.blue),
        _buildTotalCard("الربح الصافي", report.profit,
            icon: Icons.trending_up,
            color: Colors.green,
            hint: "الهامش ${margin.toStringAsFixed(1)}%"),
        _buildTotalCard("عدد الفواتير", report.invoiceCount.toDouble(),
            icon: Icons.receipt_long, color: Colors.indigo, isCount: true),
        _buildTotalCard("الديون الجديدة", report.newDebt,
            icon: Icons.person_add_alt_1, color: Colors.orange),
        _buildTotalCard("المدفوعات المستلمة", report.debtPaid,
            icon: Icons.payments, color: Colors.teal),
      ],
    );
  }

  Widget _buildReportSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// Tables scroll sideways on narrow screens instead of overflowing.
  Widget _scrollableTable(DataTable table) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: table,
      ),
    );
  }

  static const List<String> _arabicWeekdays = [
    'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد',
  ];

  Widget _buildDaysTable(SalesReport report) {
    const bold = TextStyle(fontWeight: FontWeight.bold);
    String money(double v) => DisplayFormatters.price(v);
    return _scrollableTable(
      DataTable(
        columnSpacing: 24,
        columns: const [
          DataColumn(label: Text("التاريخ")),
          DataColumn(label: Text("الفواتير"), numeric: true),
          DataColumn(label: Text("رقم الأعمال"), numeric: true),
          DataColumn(label: Text("الربح"), numeric: true),
          DataColumn(label: Text("ديون جديدة"), numeric: true),
          DataColumn(label: Text("مدفوعات"), numeric: true),
        ],
        rows: [
          for (final day in report.days)
            DataRow(cells: [
              DataCell(Text(
                  '${DateFormat('yyyy-MM-dd').format(day.date)} ${_arabicWeekdays[day.date.weekday - 1]}')),
              DataCell(Text('${day.invoiceCount}')),
              DataCell(Text(money(day.revenue))),
              DataCell(Text(money(day.profit))),
              DataCell(Text(money(day.newDebt))),
              DataCell(Text(money(day.debtPaid))),
            ]),
          DataRow(
            color: WidgetStatePropertyAll(MyColors.secondColor(context)),
            cells: [
              const DataCell(Text("المجموع", style: bold)),
              DataCell(Text('${report.invoiceCount}', style: bold)),
              DataCell(Text(money(report.revenue), style: bold)),
              DataCell(Text(money(report.profit), style: bold)),
              DataCell(Text(money(report.newDebt), style: bold)),
              DataCell(Text(money(report.debtPaid), style: bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductsSalesTable(SalesReport report) {
    return _scrollableTable(
      DataTable(
        columnSpacing: 24,
        columns: const [
          DataColumn(label: Text("المنتج")),
          DataColumn(label: Text("الكمية"), numeric: true),
          DataColumn(label: Text("رقم الأعمال"), numeric: true),
          DataColumn(label: Text("الربح"), numeric: true),
        ],
        rows: [
          for (final product in report.products)
            DataRow(cells: [
              DataCell(Text(product.name)),
              DataCell(Text(DisplayFormatters.quantity(product.quantity.round()))),
              DataCell(Text(DisplayFormatters.price(product.revenue))),
              DataCell(Text(DisplayFormatters.price(product.profit))),
            ]),
        ],
      ),
    );
  }

  /// Wide layout: everything right of the sidebar.
  Widget _buildMainContent(BuildContext context) {
    if (_showSalesReport) {
      return _buildSalesReportView(context);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildSearchField(context),
          const SizedBox(height: 16),
          _buildTotalsRow(),
          const SizedBox(height: 20),
          ..._buildProductListSection(),
        ],
      ),
    );
  }

  /// Narrow layout: one scrolling list, the controls first and the products
  /// after them (stacking the controls above a fixed-height list left no
  /// room for the products on a phone).
  Widget _buildNarrowLayout(BuildContext context) {
    if (_showSalesReport) {
      return _buildSalesReportView(context);
    }

    final header = <Widget>[
      _buildSearchField(context),
      const SizedBox(height: 16),
      _buildPeriodCard(),
      const SizedBox(height: 16),
      _buildTotalsRow(),
      const SizedBox(height: 16),
      _buildSortButtons(context, wide: false),
      const SizedBox(height: 16),
      _buildStockActions(context, wide: false),
      const SizedBox(height: 16),
      _buildSelectionBar(),
    ];

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: ScrollArrowButtons(
            onScrollUp: () => _scrollBy(-220),
            onScrollDown: () => _scrollBy(220),
          ),
        ),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: header.length + products.length,
            itemBuilder: (context, index) => index < header.length
                ? header[index]
                : _buildProductCard(products[index - header.length]),
          ),
        ),
      ],
    );
  }

  /// One product row, shared by the wide and narrow layouts. The checkbox
  /// selects it for batch barcode printing (long-press or right-click do
  /// too); the switch enables/disables it; a tap opens the edit dialog.
  Widget _buildProductCard(Map<String, dynamic> product) {
    final name = (product['productName'] ?? 'غير محدد').toString();
    final code = (product['productCodeBar'] ?? '-').toString();
    final quantity = (product['productQuantity'] ?? 0).toString();
    final price = DisplayFormatters.price(product['productPrice']);
    final buyingPrice = DisplayFormatters.price(product['productBuyingPrice']);

    final productId = product['id'] as int;
    final isSelected = _selectedProductIds.contains(productId);
    final active = isProductActive(product);
    final compact = MediaQuery.of(context).size.width < 600;

    final activeSwitch = Tooltip(
      message: active
          ? "مفعّل: يظهر في تقارير المخزون المنخفض"
          : "معطّل: لا يظهر في تقارير المخزون المنخفض",
      child: Switch(
        value: active,
        onChanged: (value) => _setProductActive(productId, value),
      ),
    );

    return Opacity(
      key: ValueKey(productId),
      opacity: active ? 1 : 0.6,
      child: InkWell(
        onSecondaryTap: () => _toggleProductSelection(productId),
        child: Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          color: _getProductPastelColor(product),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isSelected
                ? const BorderSide(color: Colors.blue, width: 3)
                : BorderSide.none,
          ),
          child: ListTile(
            onTap: () => _editProductDetails(product),
            onLongPress: () => _toggleProductSelection(productId),
            leading: Tooltip(
              message: "تحديد لطباعة الباركود",
              child: Checkbox(
                value: isSelected,
                onChanged: (_) => _toggleProductSelection(productId),
              ),
            ),
            title: Text(active ? name : "$name (معطّل)"),
            subtitle: Text(
              compact
                  ? "الكود: $code - الكمية: ${DisplayFormatters.quantity(quantity)}\n"
                      "البيع: $price دج - الشراء: $buyingPrice دج"
                  : "الكود: $code - الكمية: ${DisplayFormatters.quantity(quantity)}",
            ),
            isThreeLine: compact,
            trailing: compact
                ? activeSwitch
                : SizedBox(
                    width: 210,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("سعر البيع: $price دج"),
                              Text("سعر الشراء: $buyingPrice دج"),
                            ],
                          ),
                        ),
                        activeSwitch,
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  /// Shown above the product list only while products are checked.
  Widget _buildSelectionBar() {
    return ProductSelectionBar(
      count: _selectedProductIds.length,
      onClear: () => setState(_selectedProductIds.clear),
      onPrintBarcodes: _printSelectedBarcodes,
      onSetActive: _setSelectedActive,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWideScreen = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: const CustomPOSAppBar(showReturnButton: true, showTitle: false),
      body: isWideScreen
          ? Row(
              children: [
                _buildSidebar(context),
                Expanded(child: _buildMainContent(context)),
              ],
            )
          : _buildNarrowLayout(context),
    );
  }

  /// A figure card. [value] null shows a placeholder while loading.
  Widget _buildTotalCard(
    String label,
    double? value, {
    IconData? icon,
    Color? color,
    String? hint,
    bool isCount = false,
  }) {
    final text = value == null
        ? '…'
        : isCount
            ? value.round().toString()
            : "${DisplayFormatters.price(value)} دج";
    return Container(
      constraints: const BoxConstraints(minWidth: 140),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: MyColors.secondColor(context),
        borderRadius: BorderRadius.circular(12),
        border: color == null ? null : Border(top: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 6),
              ],
              Text(label, style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            text,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
          ),
          if (hint != null)
            Text(hint, style: const TextStyle(fontSize: 11, color: Colors.black54)),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:simple_pos/components/scrollArrowButtons.dart';
import 'package:simple_pos/components/myAppBar.dart';
import 'package:simple_pos/components/product_matching_dialog.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/local_database/model/tablealiases.dart';
import 'package:simple_pos/services/local_database/model/tablecustomers.dart';
import 'package:simple_pos/services/local_database/model/tableinvoice.dart';
import 'package:simple_pos/services/cubits/storeCubit.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/services/formatters/display_formatters.dart';
import 'package:simple_pos/services/supabase/web_realtime_service.dart';
import 'package:simple_pos/services/supabase/web_runtime.dart';
import 'package:simple_pos/services/utils/sort_utils.dart';
import 'package:simple_pos/styles/my_colors.dart';
import 'package:simple_pos/services/gemini_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/services.dart';
import 'package:arabic_reshaper/arabic_reshaper.dart';
import 'package:bidi/bidi.dart' as bidi_lib;

class POSPageOverview extends StatefulWidget {
  const POSPageOverview({Key? key}) : super(key: key);

  @override
  _POSPageOverviewState createState() => _POSPageOverviewState();
}

class _POSPageOverviewState extends State<POSPageOverview> {
  List<Map<String, dynamic>> products = [];
  List<Map<String, dynamic>> allProducts = [];
  double totalDebts = 0;
  double totalProfit = 0;
  final ScrollController _scrollController = ScrollController();
  StreamSubscription<Set<String>>? _realtimeSub;

  TextEditingController searchController = TextEditingController();
  TextEditingController applyAllController = TextEditingController();
  DateTime? startDate;
  DateTime? endDate;
  DateTime _selectedSalesDate = DateTime.now();
  bool _showDailySales = false;
  SortMode _sortMode = SortMode.latin;
  SortOrder _sortOrder = SortOrder.ascending;
  Set<int> _selectedProductIds = {};

  @override
  void initState() {
    super.initState();
    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
    _loadData(store);
    searchController.addListener(_onSearchChanged);
    _listenToImportStatus();
    if (useSupabaseWeb) {
      _realtimeSub = WebRealtimeService.instance.changes.listen((tables) {
        if ((tables.contains('stock') ||
                tables.contains('customers') ||
                tables.contains('invoices')) &&
            mounted) {
          final currentStore =
              BlocProvider.of<StoreCubit>(context, listen: false).state;
          _loadData(currentStore);
        }
      });
    }
  }

  void _listenToImportStatus() {
    context.read<ImportCubit>().stream.listen((state) {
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

    final invoiceTable = DInvoiceTable();
    final invoices = await invoiceTable.getInvoices(store);

    double profit = 0;
    for (var invoice in invoices) {
      if (invoice['profit'] != null && !isInvoiceVoided(invoice)) {
        DateTime invoiceDate =
            DateTime.tryParse(invoice['date'] ?? '') ?? DateTime.now();

        if ((startDate == null ||
                invoiceDate.isAfter(startDate!.subtract(const Duration(days: 1)))) &&
            (endDate == null ||
                invoiceDate.isBefore(endDate!.add(const Duration(days: 1))))) {
          profit += double.tryParse(invoice['profit'].toString()) ?? 0;
        }
      }
    }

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
      totalProfit = profit;
      totalDebts = debts;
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

  Future<List<Map<String, dynamic>>> _getDailySalesData(DateTime date, int storeId) async {
    final dateStr = DateFormat('yyyy-MM-dd').format(date);
    final invoiceTable = DInvoiceTable();
    final invoices = await invoiceTable.getInvoices(storeId);

    final dailyInvoices = invoices.where((inv) {
      if (isInvoiceVoided(inv)) return false;
      final invoiceDate = DateTime.tryParse(inv['date']?.toString() ?? '');
      if (invoiceDate == null) return false;
      return DateFormat('yyyy-MM-dd').format(invoiceDate) == dateStr;
    }).toList();
    if (dailyInvoices.isEmpty) return [];

    final itemTable = DInvoiceItemsTable();
    Map<String, Map<String, dynamic>> aggregatedSales = {};

    for (var invoice in dailyInvoices) {
      final items = await itemTable.getItemsByInvoiceId(invoice['id'] as int);
      for (var item in items) {
        final code = item['productCodeBar'] as String;
        final name = item['productName'] as String;
        final price = double.tryParse(item['price']?.toString() ?? '0') ?? 0.0;
        final qty = double.tryParse(item['quantity']?.toString() ?? '0') ?? 0.0;
        final profit = double.tryParse(item['profit']?.toString() ?? '0') ?? 0.0;

        if (aggregatedSales.containsKey(code)) {
          aggregatedSales[code]!['quantity'] += qty;
          aggregatedSales[code]!['totalProfit'] += profit;
        } else {
          aggregatedSales[code] = {
            'name': name,
            'unitPrice': price,
            'quantity': qty,
            'totalProfit': profit,
          };
        }
      }
    }

    return aggregatedSales.values.map((sale) {
      final totalQty = sale['quantity'] as double;
      final totalProfit = sale['totalProfit'] as double;
      return {
        ...sale,
        'profitPerUnit': totalQty > 0 ? totalProfit / totalQty : 0.0,
      };
    }).toList();
  }

  String _fixArabic(String text) {
    try {
      final reshaped = ArabicReshaper().reshape(text);
      final visualCodes = bidi_lib.logicalToVisual(reshaped);
      return String.fromCharCodes(visualCodes);
    } catch (e) {
      return text;
    }
  }

  Color _getProductPastelColor(Map<String, dynamic> product) {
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

    final allProducts = await DStockTable().getProductsByStore(store);
    for (var product in allProducts) {
      await DStockTable().updateProductById(
        id: product['id'] as int,
        newMinStock: minStock,
      );
    }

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

  Future<void> _printSelectedBarcodes() async {
    if (_selectedProductIds.isEmpty) return;

    final selected = allProducts.where((p) => _selectedProductIds.contains(p['id'] as int));
    // EAN-13 needs 12 digits (checksum computed) or 13 digits; anything else
    // would make the whole PDF fail to render, so skip it and say so.
    final ean13Pattern = RegExp(r'^\d{12,13}$');
    final selectedProducts = selected
        .where((p) => ean13Pattern.hasMatch(p['productCodeBar']?.toString().trim() ?? ''))
        .toList();
    final skipped = selected.length - selectedProducts.length;

    if (skipped > 0 && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم تجاهل $skipped منتج بدون باركود EAN-13 صالح')),
      );
    }
    if (selectedProducts.isEmpty) return;

    final fontData = await rootBundle.load("assets/fonts/NotoNaskhArabic-VariableFont_wght.ttf");
    final ttf = pw.Font.ttf(fontData);

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        textDirection: pw.TextDirection.ltr,
        build: (pw.Context context) {
          return [
            pw.Wrap(
              spacing: 20,
              runSpacing: 20,
              children: selectedProducts.map((product) {
                final name = product['productName']?.toString() ?? 'منتج';
                final code = product['productCodeBar']?.toString().trim() ?? '';
                return pw.Column(
                  children: [
                    pw.Text(
                      _fixArabic(name),
                      style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, font: ttf),
                    ),
                    pw.BarcodeWidget(
                      barcode: pw.Barcode.ean13(),
                      data: code.length == 13 ? code.substring(0, 12) : code,
                      width: 100,
                      height: 50,
                    ),
                    pw.Text(code, style: const pw.TextStyle(fontSize: 10)),
                  ],
                );
              }).toList(),
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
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

    final allProducts = await DStockTable().getProductsByStore(store);
    final filtered = allProducts.where((dynamic itemObj) {
      final item = itemObj as Map<String, dynamic>;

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

    final fontData = await rootBundle.load("assets/fonts/NotoNaskhArabic-VariableFont_wght.ttf");
    final ttf = pw.Font.ttf(fontData);

    final pdf = pw.Document();
    pdf.addPage(
      pw.MultiPage(
        textDirection: pw.TextDirection.ltr,
        build: (pw.Context context) {
          return [
            pw.Text(
              _fixArabic(selection == 'low' ? options['low']! : (selection == 'out' ? options['out']! : options['yellow']!)),
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, font: ttf),
              textAlign: pw.TextAlign.right,
            ),
            pw.SizedBox(height: 20),
            pw.TableHelper.fromTextArray(
              headers: [
                _fixArabic("المخزون الحالي"),
                _fixArabic("اسم المنتج"),
              ],
              data: filtered.map((item) {
                final product = item as Map<String, dynamic>;
                return [
                  product['productQuantity']?.toString() ?? '0',
                  _fixArabic(product['productName']?.toString() ?? ''),
                ];
              }).toList(),
              headerStyle: pw.TextStyle(font: ttf, fontWeight: pw.FontWeight.bold),
              cellStyle: pw.TextStyle(font: ttf),
              cellAlignment: pw.Alignment.centerRight,
              border: pw.TableBorder.all(width: 0.5),
            ),
          ];
        },
      ),
    );

    await Printing.layoutPdf(onLayout: (PdfPageFormat format) async => pdf.save());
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

              final pdf = pw.Document();

              pdf.addPage(
                pw.MultiPage(
                  build: (pw.Context context) {
                    return [
                      pw.Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: List.generate(
                          count,
                          (index) => pw.Column(
                            children: [
                              pw.Text(productName,
                                  style: pw.TextStyle(
                                      fontSize: 12, fontWeight: pw.FontWeight.bold)),
                              pw.BarcodeWidget(
                                barcode: pw.Barcode.ean13(),
                                data: code.length == 13 ? code.substring(0, 12) : code,
                                width: 100,
                                height: 50,
                              ),
                              pw.Text(code, style: const pw.TextStyle(fontSize: 10)),
                            ],
                          ),
                        ),
                      ),
                    ];
                  },
                ),
              );

              await Printing.layoutPdf(
                onLayout: (PdfPageFormat format) async => pdf.save(),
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

    final bytes = result.files.single.bytes!;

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

      final extracted = await GeminiService.instance.extractProductsFromImage(bytes);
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

  Future<void> _pickStartDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        startDate = picked;
      });
      final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
      _loadData(store);
    }
  }

  Future<void> _pickEndDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: endDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        endDate = picked;
      });
      final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
      _loadData(store);
    }
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16.0),
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "لوحة التحكم",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text("تصفية حسب التاريخ", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: _pickStartDate,
                  child: Text(
                    startDate != null
                        ? DateFormat('yyyy-MM-dd').format(startDate!)
                        : "البداية",
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: _pickEndDate,
                  child: Text(
                    endDate != null
                        ? DateFormat('yyyy-MM-dd').format(endDate!)
                        : "النهاية",
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text("ترتيب المنتجات", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _toggleSortMode,
                  icon: Icon(_sortMode == SortMode.latin ? Icons.sort : Icons.sort_outlined, size: 18),
                  label: Text(
                    _sortMode == SortMode.latin ? "A-Z" : "عربي",
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _toggleSortOrder,
                  icon: Icon(_sortOrder == SortOrder.ascending ? Icons.arrow_upward : Icons.arrow_downward, size: 18),
                  label: Text(
                    _sortOrder == SortOrder.ascending ? "تصاعدي" : "تنازلي",
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text("إدارة المخزون", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black12),
            ),
            child: Column(
              children: [
                TextField(
                  controller: applyAllController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "الحد الأدنى للكل",
                    isDense: true,
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
                      _applyAllMinStock(store);
                    },
                    child: const Text("تطبيق على الكل"),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
                      _exportLowStockPdf(store);
                    },
                    icon: const Icon(Icons.picture_as_pdf, size: 18),
                    label: const Text("تصدير PDF"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _addProductFromImage(),
                      icon: const Icon(Icons.image_search, size: 18),
                      label: const Text("اضف منتجات من صورة"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: MyColors.mainColor(context),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _showSavedAliasesDialog,
                      icon: const Icon(Icons.link, size: 18),
                      label: const Text("الأسماء المحفوظة"),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _showDailySales = true;
                        });
                      },
                      icon: const Icon(Icons.analytics, size: 18),
                      label: const Text("المبيعات اليومية"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    
  }

  Widget _buildDailySalesView(BuildContext context) {
    final store = BlocProvider.of<StoreCubit>(context, listen: false).state;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    _showDailySales = false;
                  });
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text("العودة"),
              ),
              Text(
                DateFormat('yyyy-MM-dd').format(_selectedSalesDate),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () {
                      setState(() {
                        _selectedSalesDate = _selectedSalesDate.subtract(const Duration(days: 1));
                      });
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () {
                      setState(() {
                        _selectedSalesDate = _selectedSalesDate.add(const Duration(days: 1));
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _getDailySalesData(_selectedSalesDate, store),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("حدث خطأ: ${snapshot.error}"));
                }
                final salesData = snapshot.data ?? [];
                if (salesData.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.info_outline, size: 48, color: Colors.grey),
                        SizedBox(height: 16),
                        Text("لا توجد مبيعات لهذا اليوم", style: TextStyle(fontSize: 16, color: Colors.grey)),
                      ],
                    ),
                  );
                }

                double totalDailyProfit = 0;
                for (var sale in salesData) {
                  totalDailyProfit += (sale['totalProfit'] as double);
                }

                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: DataTable(
                          columnSpacing: 20,
                          columns: const [
                            DataColumn(label: Text("المنتج")),
                            DataColumn(label: Text("السعر")),
                            DataColumn(label: Text("ربح الوحدة")),
                            DataColumn(label: Text("الكمية")),
                            DataColumn(label: Text("إجمالي الربح")),
                          ],
                          rows: salesData.map((sale) {
                            return DataRow(cells: [
                              DataCell(Text(sale['name'] as String)),
                              DataCell(Text(DisplayFormatters.price(sale['unitPrice']))),
                              DataCell(Text(DisplayFormatters.price(sale['profitPerUnit']))),
                              DataCell(Text(DisplayFormatters.quantity(sale['quantity']))),
                              DataCell(Text(DisplayFormatters.price(sale['totalProfit']))),
                            ]);
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: MyColors.secondColor(context),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("إجمالي ربح اليوم:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(
                            "${DisplayFormatters.price(totalDailyProfit)} دج",
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    if (_showDailySales) {
      return _buildDailySalesView(context);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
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
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTotalCard("مجموع الديون", totalDebts),
              _buildTotalCard("الربح الكلي", totalProfit),
            ],
          ),
          const SizedBox(height: 20),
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
        ],
      ),
    );
  }

  /// One product row, shared by the wide and narrow layouts.
  /// Long-press (touch) or right-click (mouse) selects it for batch barcode
  /// printing; while a selection exists, a plain tap toggles selection too.
  Widget _buildProductCard(Map<String, dynamic> product) {
    final name = (product['productName'] ?? 'غير محدد').toString();
    final code = (product['productCodeBar'] ?? '-').toString();
    final quantity = (product['productQuantity'] ?? 0).toString();
    final price = DisplayFormatters.price(product['productPrice']);
    final buyingPrice = DisplayFormatters.price(product['productBuyingPrice']);

    final productId = product['id'] as int;
    final isSelected = _selectedProductIds.contains(productId);
    final selecting = _selectedProductIds.isNotEmpty;

    return InkWell(
      key: ValueKey(productId),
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
          onTap: selecting
              ? () => _toggleProductSelection(productId)
              : () => _editProductDetails(product),
          onLongPress: () => _toggleProductSelection(productId),
          leading: selecting
              ? Icon(
                  isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: isSelected ? Colors.blue : Colors.black38,
                )
              : null,
          title: Text(name),
          subtitle: Text(
            "الكود: $code - الكمية: ${DisplayFormatters.quantity(quantity)}",
          ),
          trailing: SizedBox(
            width: 140,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("سعر البيع: $price دج"),
                Text("سعر الشراء: $buyingPrice دج"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Shown above the product list only while products are selected.
  Widget _buildSelectionBar() {
    if (_selectedProductIds.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue),
      ),
      child: Row(
        children: [
          Text(
            "${_selectedProductIds.length} محدد",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () => setState(_selectedProductIds.clear),
            icon: const Icon(Icons.close),
            label: const Text("إلغاء التحديد"),
          ),
          const SizedBox(width: 8),
          ElevatedButton.icon(
            onPressed: _printSelectedBarcodes,
            icon: const Icon(Icons.qr_code_2),
            label: const Text("طباعة الباركود"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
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
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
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
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: _pickStartDate,
                        child: Text(
                          startDate != null
                              ? "من: ${DateFormat('yyyy-MM-dd').format(startDate!)}"
                              : "اختر تاريخ البداية",
                        ),
                      ),
                      ElevatedButton(
                        onPressed: _pickEndDate,
                        child: Text(
                          endDate != null
                              ? "إلى: ${DateFormat('yyyy-MM-dd').format(endDate!)}"
                              : "اختر تاريخ النهاية",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _toggleSortMode,
                        icon: Icon(_sortMode == SortMode.latin ? Icons.sort : Icons.sort_outlined),
                        label: Text(
                          _sortMode == SortMode.latin ? "A-Z ↔️ العربية" : "العربية ↔️ A-Z",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyColors.mainColor(context),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: _toggleSortOrder,
                        icon: Icon(_sortOrder == SortOrder.ascending ? Icons.arrow_upward : Icons.arrow_downward),
                        label: Text(
                          _sortOrder == SortOrder.ascending ? "تصاعدي ↑" : "تنازلي ↓",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyColors.mainColor(context),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Column(
                      children: [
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
                              onPressed: () {
                                final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
                                _applyAllMinStock(store);
                              },
                              child: const Text("تطبيق"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              final store = BlocProvider.of<StoreCubit>(context, listen: false).state;
                              _exportLowStockPdf(store);
                            },
                            icon: const Icon(Icons.picture_as_pdf),
                            label: const Text("تصدير تقرير المخزون"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () => _addProductFromImage(),
                            icon: const Icon(Icons.image_search),
                            label: const Text("اضف منتجات من صورة"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: MyColors.mainColor(context),
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: _showSavedAliasesDialog,
                            icon: const Icon(Icons.link),
                            label: const Text("الأسماء المحفوظة"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildTotalCard("مجموع الديون", totalDebts),
                      _buildTotalCard("الربح الكلي", totalProfit),
                    ],
                  ),
                  const SizedBox(height: 20),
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
                ],
              ),
            ),
          );
  }

  Widget _buildTotalCard(String label, double value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: MyColors.secondColor(context),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value.toStringAsFixed(2),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

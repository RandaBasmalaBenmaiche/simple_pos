import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:simple_pos/services/local_database/model/tablestock.dart';
import 'package:simple_pos/services/local_database/model/tablealiases.dart';
import 'package:simple_pos/services/utils/log.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_pos/services/cubits/import_cubit.dart';
import 'package:simple_pos/services/cubits/notification_cubit.dart';
import 'package:simple_pos/services/sync/sync_service.dart';

class ProductMatchingDialog extends StatefulWidget {
  final List<Map<String, String>> extractedProducts;
  final int storeId;

  const ProductMatchingDialog({
    super.key,
    required this.extractedProducts,
    required this.storeId,
  });

  @override
  State<ProductMatchingDialog> createState() => _ProductMatchingDialogState();
}

class _ProductMatchingDialogState extends State<ProductMatchingDialog> {
  List<Map<String, dynamic>> matchingData = [];
  bool isImporting = false;

  @override
  void initState() {
    super.initState();
    _initializeMatchingData();
  }

  @override
  void dispose() {
    for (var item in matchingData) {
      (item['nameController'] as TextEditingController).dispose();
      (item['qtyController'] as TextEditingController).dispose();
      (item['controller'] as TextEditingController).dispose();
    }
    super.dispose();
  }

  final DStockTable _stockTable = DStockTable();

  // Lookup data for this store, loaded once (and again after a cloud sync)
  // instead of re-scanning the alias and stock tables for every item and,
  // in the search box, for every product on every keystroke.
  List<Map<String, dynamic>> _storeProducts = [];
  Map<String, Map<String, dynamic>> _productByName = {};
  Map<String, Map<String, dynamic>> _aliasByNameInStore = {};
  Map<String, Map<String, dynamic>> _aliasByNameGlobal = {};
  Map<int, List<String>> _aliasNamesByProductId = {};

  static String _nameKey(Object? name) =>
      (name?.toString() ?? '').trim().toLowerCase();

  Future<void> _loadLookups() async {
    final storeId = widget.storeId;
    final products = await _stockTable.getProductsByStore(storeId);
    final aliases = await DAliasesTable().getAllAliases();

    // getProductsByStore is id-descending: keeping the first entry per name
    // keeps the highest id, like getProductByName.
    final productByName = <String, Map<String, dynamic>>{};
    for (final product in products) {
      productByName.putIfAbsent(_nameKey(product['productName']), () => product);
    }

    // Aliases are in id order: the first per name is what the single-name
    // lookups (getAliasForName / getAliasForNameGlobal) returned.
    final aliasByNameInStore = <String, Map<String, dynamic>>{};
    final aliasByNameGlobal = <String, Map<String, dynamic>>{};
    final aliasNamesByProductId = <int, List<String>>{};
    for (final alias in aliases) {
      final key = _nameKey(alias['alias_name']);
      aliasByNameGlobal.putIfAbsent(key, () => alias);
      if (alias['store_id'] == storeId) {
        aliasByNameInStore.putIfAbsent(key, () => alias);
        aliasNamesByProductId
            .putIfAbsent(alias['product_id'] as int, () => [])
            .add(alias['alias_name'].toString().toLowerCase());
      }
    }

    _storeProducts = products;
    _productByName = productByName;
    _aliasByNameInStore = aliasByNameInStore;
    _aliasByNameGlobal = aliasByNameGlobal;
    _aliasNamesByProductId = aliasNamesByProductId;
  }

  /// The local product an alias points to: by sync_id first, then by the
  /// local product_id.
  Future<Map<String, dynamic>?> _productForAlias(Map<String, dynamic> alias) async {
    final productSyncId = alias['product_sync_id']?.toString();
    if (productSyncId != null && productSyncId.isNotEmpty) {
      final product = await _stockTable.getProductBySyncId(productSyncId);
      if (product != null) return product;
    }
    final productId = alias['product_id'] as int?;
    return productId == null ? null : _stockTable.getProductById(productId);
  }

  Future<void> _initializeMatchingData() async {
    await _loadLookups();
    final List<Map<String, dynamic>> data = [];

    for (var item in widget.extractedProducts) {
      final name = item['name']!;
      final qty = item['quantity']!;

      // Check for alias
      final aliasMatch = _aliasByNameInStore[_nameKey(name)];
      int? matchedProductId;
      String? matchedProductName;

      if (aliasMatch != null) {
        final product = await _productForAlias(aliasMatch);
        matchedProductId = product?['id'] as int?;
        matchedProductName = product?['productName'] as String?;
      } else {
        // Also check for exact name match
        final productMatch = _productByName[_nameKey(name)];
        if (productMatch != null) {
          matchedProductId = productMatch['id'] as int;
          matchedProductName = productMatch['productName'] as String?;
        }
      }

      data.add({
        'extractedName': name,
        'extractedQuantity': qty,
        'matchedProductId': matchedProductId,
        'matchedProductName': matchedProductName,
        'nameController': TextEditingController(text: name),
        'qtyController': TextEditingController(text: qty),
        'controller': TextEditingController(text: matchedProductName ?? ''),
      });
    }

    setState(() {
      matchingData = data;
    });
  }

  Future<void> _confirmImport() async {
    final importCubit = context.read<ImportCubit>();
    final notificationCubit = context.read<NotificationCubit>();

    // Pass the matching data to the cubit for background processing
    importCubit.importProducts(
      matchingData: matchingData,
      storeId: widget.storeId,
      notificationCubit: notificationCubit,
    );

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _suggestMatch(Map<String, dynamic> item) async {
    final name = (item['nameController'] as TextEditingController).text;
    if (name.trim().isEmpty) return;

    logDebug('Suggesting match for: "$name" in store: ${widget.storeId}');
    final key = _nameKey(name);

    // 1. Try to find a match locally first
    Map<String, dynamic>? aliasMatch = _aliasByNameInStore[key];
    Map<String, dynamic>? productMatch = _productByName[key];

    // 2. If no match was found locally, sync from the cloud and search again.
    //    flush() waits for a sync that is already running (and the re-run
    //    this request adds), so no polling is needed.
    if (aliasMatch == null && productMatch == null) {
      logDebug('No local match found. Syncing from cloud...');
      await SyncService.instance.flush();
      await _loadLookups();
      aliasMatch = _aliasByNameInStore[key];
      productMatch = _productByName[key];
    }

    // 3. If still no match, try searching for the alias GLOBALLY (across all stores)
    if (aliasMatch == null && productMatch == null) {
      final globalAlias = _aliasByNameGlobal[key];
      if (globalAlias != null) {
        final productSyncId = globalAlias['product_sync_id']?.toString();
        if (productSyncId != null && productSyncId.isNotEmpty) {
          final product = await _stockTable.getProductBySyncId(productSyncId);
          if (product != null) {
            aliasMatch = globalAlias; // Treat as a match since the product exists locally
          }
        }
      }
    }

    // 4. Handle alias match
    if (aliasMatch != null) {
      final product = await _productForAlias(aliasMatch);
      final matchedProductId = product?['id'] as int?;
      final matchedProductName = product?['productName'] as String?;
      if (matchedProductId == null) {
        logDebug('Alias found, but its product is not in local stock');
      }

      if (matchedProductId != null) {
        setState(() {
          item['matchedProductId'] = matchedProductId;
          item['matchedProductName'] = matchedProductName;
          (item['controller'] as TextEditingController).text = matchedProductName ?? '';
        });
        return;
      }
    }

    // 5. Handle exact name match in stock
    if (productMatch != null) {
      setState(() {
        item['matchedProductId'] = productMatch?['id'];
        item['matchedProductName'] = productMatch?['productName'];
        (item['controller'] as TextEditingController).text = productMatch?['productName'] ?? '';
      });
      return;
    }

    // No match found after local, remote, and global attempts
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("لم يتم العثور على منتج مطابق")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (matchingData.isEmpty) {
      return const AlertDialog(
        content: Text("جاري تحميل البيانات..."),
      );
    }

    return AlertDialog(
      title: const Text("مطابقة المنتجات", textAlign: TextAlign.center),
      content: SizedBox(
        width: MediaQuery.of(context).size.width * 0.8,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DataTable(
                columns: const [
                  DataColumn(label: Text("المنتج المستخرج")),
                  DataColumn(label: Text("الكمية")),
                  DataColumn(label: Text("مطابقة في المخزن")),
                ],
                rows: matchingData.map((item) {
                  return DataRow(
                    cells: [
                      DataCell(
                        SizedBox(
                          width: 200,
                          child: TextField(
                            controller: item['nameController'] as TextEditingController,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 80,
                          child: TextField(
                            controller: item['qtyController'] as TextEditingController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              isDense: true,
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 250,
                          child: Row(
                            children: [
                              Expanded(
                                child: TypeAheadField<Map<String, dynamic>>(
                                  controller: item['controller'] as TextEditingController,
                                  suggestionsCallback: (pattern) {
                                    final query = pattern.toLowerCase();
                                    // Products whose name matches OR one of
                                    // whose saved names (aliases) matches.
                                    return _storeProducts.where((p) {
                                      final name = (p['productName'] as String).toLowerCase();
                                      if (name.contains(query)) return true;
                                      final aliasNames = _aliasNamesByProductId[p['id']];
                                      return aliasNames != null &&
                                          aliasNames.any((alias) => alias.contains(query));
                                    }).toList();
                                  },
                                  itemBuilder: (context, product) {
                                    return ListTile(
                                      title: Text(product['productName'] ?? ''),
                                    );
                                  },
                                  onSelected: (product) {
                                    setState(() {
                                      item['matchedProductId'] = product['id'];
                                      item['matchedProductName'] = product['productName'];
                                      (item['controller'] as TextEditingController).text = product['productName'];
                                    });
                                  },
                                  builder: (context, controller, focusNode) {
                                    return TextField(
                                      controller: item['controller'] as TextEditingController,
                                      focusNode: focusNode,
                                      decoration: const InputDecoration(
                                        hintText: "بحث عن منتج...",
                                        isDense: true,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.link, size: 20, color: Colors.blue),
                                onPressed: () => _suggestMatch(item),
                                tooltip: "ربط تلقائي",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("إلغاء"),
        ),
        ElevatedButton(
          onPressed: isImporting ? null : _confirmImport,
          child: isImporting
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Text("تأكيد واستيراد"),
        ),
      ],
    );
  }
}

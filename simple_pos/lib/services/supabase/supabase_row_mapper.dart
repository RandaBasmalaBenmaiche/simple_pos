class SupabaseRowMapper {
  /// Set by a Postgres trigger and only used to page incremental pulls; it
  /// never belongs in local rows or in uploads.
  static const String serverOnlyColumn = 'server_updated_at';

  static Map<String, dynamic> toRemote(
    String table,
    Map<String, dynamic> local,
  ) {
    final normalized = Map<String, dynamic>.from(local)
      ..remove('id')
      ..remove(serverOnlyColumn);

    switch (table) {
      case 'stock':
        return {
          ...normalized,
          'productname': normalized['productName'],
          'productprice': normalized['productPrice'],
          'productbuyingprice': normalized['productBuyingPrice'],
          'productcodebar': normalized['productCodeBar'],
          'productquantity': normalized['productQuantity'],
          'min_stock': normalized['min_stock'],
        }..removeWhere((key, _) => _stockCamelKeys.contains(key));
      case 'product_aliases':
        return {
          ...normalized,
        }..remove('product_id')..remove('store_id');
      case 'invoice_items':
        return {
          ...normalized,
          'productcodebar': normalized['productCodeBar'],
          'productname': normalized['productName'],
          'totalprice': normalized['totalPrice'],
        }..removeWhere((key, _) => _invoiceItemCamelKeys.contains(key));
      default:
        return normalized;
    }
  }

  static Map<String, dynamic> fromRemote(
    String table,
    Map<String, dynamic> rawRemote,
  ) {
    final remote = Map<String, dynamic>.from(rawRemote)..remove(serverOnlyColumn);
    switch (table) {
      case 'stock':
        return {
          ...remote,
          'productName': remote['productName'] ?? remote['productname'],
          'productPrice': remote['productPrice'] ?? remote['productprice'],
          'productBuyingPrice':
              remote['productBuyingPrice'] ?? remote['productbuyingprice'],
          'productCodeBar':
              remote['productCodeBar'] ?? remote['productcodebar'],
          'productQuantity':
              remote['productQuantity'] ?? remote['productquantity'],
        };
      case 'invoice_items':
        return {
          ...remote,
          'productCodeBar':
              remote['productCodeBar'] ?? remote['productcodebar'],
          'productName': remote['productName'] ?? remote['productname'],
          'totalPrice': remote['totalPrice'] ?? remote['totalprice'],
        };
      default:
        return remote;
    }
  }

  static const _stockCamelKeys = {
    'productName',
    'productPrice',
    'productBuyingPrice',
    'productCodeBar',
    'productQuantity',
  };

  static const _invoiceItemCamelKeys = {
    'productCodeBar',
    'productName',
    'totalPrice',
  };
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../shared/models/models.dart';

/// Thin wrapper around Open Food Facts' public search API
/// (https://world.openfoodfacts.org) — free, no API key. Used to back food
/// search with real product data instead of a hardcoded list.
class OpenFoodFactsClient {
  static const _baseUrl = 'https://world.openfoodfacts.org/cgi/search.pl';
  static const _productUrl = 'https://world.openfoodfacts.org/api/v2/product';

  // Open Food Facts asks API consumers to identify themselves so they can
  // reach out about abuse: https://openfoodfacts.github.io/openfoodfacts-server/api/#requests
  static const _userAgent = 'GainStack - Flutter - Version 1.0.0 - https://cenkgrs.github.io/Fitness-App-Flutter';

  /// [country] is an Open Food Facts country tag (e.g. 'Turkey', 'Germany')
  /// — user-selected in Settings. Empty means no filter: search spans the
  /// whole global catalog, since users outside Turkey use this app too.
  Future<List<Food>> search(String query, {String country = ''}) async {
    if (query.trim().isEmpty) return const [];

    final uri = Uri.parse(_baseUrl).replace(queryParameters: {
      'search_terms': query,
      'search_simple': '1',
      'action': 'process',
      'json': '1',
      'page_size': '20',
      'lc': 'tr',
      // Without an explicit sort, OFF's relevance ranking surfaces a lot of
      // obscure/mislabeled entries (wrong-language names, junk brands) above
      // well-known products — sorting by scan popularity pushes the products
      // people actually recognize to the top instead.
      'sort_by': 'unique_scans_n',
      if (country.isNotEmpty) ...{
        'tagtype_0': 'countries',
        'tag_contains_0': 'contains',
        'tag_0': country,
      },
      'fields': 'code,product_name,product_name_tr,brands,nutriments,unique_scans_n',
    });

    final response = await http.get(uri, headers: {'User-Agent': _userAgent});
    if (response.statusCode != 200) return const [];

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final products = body['products'] as List<dynamic>? ?? [];

    return products
        .map(_mapProduct)
        .whereType<Food>()
        .toList();
  }

  /// Looks up a single product by its scanned barcode — a direct hit from a
  /// camera scan, so (unlike [search]) there's no ambiguity to rank/filter:
  /// any product OFF returns for this exact code is the one the user meant.
  Future<Food?> getByBarcode(String barcode) async {
    final code = barcode.trim();
    if (code.isEmpty) return null;

    final uri = Uri.parse('$_productUrl/$code.json').replace(queryParameters: {
      'fields': 'code,product_name,product_name_tr,brands,nutriments',
    });
    final response = await http.get(uri, headers: {'User-Agent': _userAgent});
    if (response.statusCode != 200) return null;

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    if (body['status'] != 1) return null; // OFF's "not found" signal
    final product = body['product'] as Map<String, dynamic>?;
    if (product == null) return null;

    return _mapProduct(product, requireScans: false);
  }

  Food? _mapProduct(dynamic raw, {bool requireScans = true}) {
    final product = raw as Map<String, dynamic>;
    final code = product['code'] as String?;
    final name = (product['product_name_tr'] as String?)?.trim().isNotEmpty == true
        ? product['product_name_tr'] as String
        : product['product_name'] as String?;
    final nutriments = product['nutriments'] as Map<String, dynamic>?;
    final calories = (nutriments?['energy-kcal_100g'] as num?)?.toDouble();
    // Entries nobody has ever scanned are disproportionately the
    // mislabeled/junk ones (wrong product, wrong language, placeholder
    // names) — filtering them out is a stronger quality signal than
    // anything in the name/brand fields themselves.
    final scans = (product['unique_scans_n'] as num?)?.toInt() ?? 0;

    if (code == null || name == null || name.isEmpty || calories == null) {
      return null;
    }
    if (requireScans && scans < 1) return null;

    return Food(
      id: code,
      name: name,
      brand: (product['brands'] as String?)?.split(',').first.trim(),
      caloriesPer100g: calories,
      proteinPer100g: (nutriments?['proteins_100g'] as num?)?.toDouble() ?? 0,
      carbsPer100g: (nutriments?['carbohydrates_100g'] as num?)?.toDouble() ?? 0,
      fatPer100g: (nutriments?['fat_100g'] as num?)?.toDouble() ?? 0,
    );
  }
}

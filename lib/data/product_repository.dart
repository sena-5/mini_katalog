import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/product.dart';

/// Loads demo catalog products from the bundled JSON asset.
class ProductRepository {
  static const String _productsAssetPath = 'assets/data/products.json';

  Future<List<Product>> fetchProducts() async {
    final rawJson = await rootBundle.loadString(_productsAssetPath);
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = decoded['data'] as List<dynamic>? ?? <dynamic>[];

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }
}

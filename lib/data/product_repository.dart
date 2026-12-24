import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verisini sağlayan sınıf.
///
/// Gerçek bir API yerine `assets/data/products.json` dosyası okunur
/// (JSON simülasyonu). Ağ gecikmesini taklit etmek için kısa bir bekleme eklenir.
class ProductRepository {
  ProductRepository._();

  static final ProductRepository instance = ProductRepository._();

  static const String _assetPath = 'assets/data/products.json';

  List<Product>? _cache;

  Future<List<Product>> fetchProducts() async {
    if (_cache != null) return _cache!;

    // Sunucudan veri geliyormuş gibi kısa bir gecikme.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final raw = await rootBundle.loadString(_assetPath);
    final list = jsonDecode(raw) as List<dynamic>;
    _cache = list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  /// Ürünlerdeki benzersiz kategorileri döndürür.
  static List<String> categoriesOf(List<Product> products) {
    final set = <String>{for (final p in products) p.category};
    return set.toList()..sort();
  }

  /// Arama metni ve kategoriye göre basit filtreleme.
  static List<Product> filter(
    List<Product> products, {
    String query = '',
    String? category,
  }) {
    final q = query.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory = category == null || p.category == category;
      final matchesQuery =
          q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.tagline.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}

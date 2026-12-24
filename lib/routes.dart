// Yönerge material.dart kullanımını istiyor (ekstra paket yok).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_list_screen.dart';

/// Uygulamadaki isimli rotalar (Named Routes).
class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String products = '/urunler';
  static const String productDetail = '/urun-detay';
  static const String cart = '/sepet';

  /// Rota adına göre sayfayı oluşturur ve Route Arguments'ı sayfaya iletir.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );
      case products:
        final args =
            settings.arguments as ProductListArgs? ?? const ProductListArgs();
        return MaterialPageRoute(
          builder: (_) => ProductListScreen(args: args),
          settings: settings,
        );
      case productDetail:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ProductDetailScreen(product: product),
          settings: settings,
        );
      case cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Sayfa bulunamadı'))),
          settings: settings,
        );
    }
  }
}

/// Ürün listesi sayfasına taşınan argümanlar.
class ProductListArgs {
  const ProductListArgs({this.category, this.query = ''});

  final String? category;
  final String query;
}

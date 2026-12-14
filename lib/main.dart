import 'package:flutter/material.dart';
import 'data/cart_manager.dart';
import 'data/product_repository.dart';
import 'models/product.dart';
import 'screens/cart_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatefulWidget {
  const MiniKatalogApp({super.key});

  @override
  State<MiniKatalogApp> createState() => _MiniKatalogAppState();
}

class _MiniKatalogAppState extends State<MiniKatalogApp> {
  final ProductRepository _repository = ProductRepository();
  final CartManager _cartManager = CartManager();

  @override
  void dispose() {
    _cartManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: DiscoverScreen.routeName,
      onGenerateRoute: (RouteSettings settings) {
        switch (settings.name) {
          case DiscoverScreen.routeName:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => DiscoverScreen(
                repository: _repository,
                cartManager: _cartManager,
              ),
            );
          case ProductDetailScreen.routeName:
            final args = settings.arguments;
            if (args is Product) {
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => ProductDetailScreen(
                  product: args,
                  cartManager: _cartManager,
                ),
              );
            }
            return MaterialPageRoute<void>(
              builder: (_) => DiscoverScreen(
                repository: _repository,
                cartManager: _cartManager,
              ),
            );
          case CartScreen.routeName:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => CartScreen(cartManager: _cartManager),
            );
          default:
            return MaterialPageRoute<void>(
              builder: (_) => DiscoverScreen(
                repository: _repository,
                cartManager: _cartManager,
              ),
            );
        }
      },
    );
  }
}

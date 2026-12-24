// Yönerge material.dart kullanımını istiyor (ekstra paket yok).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'data/cart_controller.dart';
import 'routes.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(MiniKatalogApp(cart: CartController()));
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key, required this.cart});

  final CartController cart;

  @override
  Widget build(BuildContext context) {
    // CartScope sayesinde sepet bilgisi tüm sayfalarda erişilebilir olur.
    return CartScope(
      controller: cart,
      child: MaterialApp(
        title: 'Mini Katalog',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.home,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}

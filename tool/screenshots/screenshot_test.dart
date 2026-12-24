// Uygulamanın ekran görüntülerini üretir (emülatör gerekmeden).
// Çalıştırma: flutter test tool/screenshots/screenshot_test.dart --update-goldens
// Çıktılar: screenshots/ klasörü.
import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart_controller.dart';
import 'package:mini_katalog/data/product_repository.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/widgets/category_chips.dart';

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final path in paths) {
    final bytes = File(path).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

void main() {
  setUpAll(() async {
    final root = Platform.environment['FLUTTER_ROOT']!;
    await _loadFont('Roboto', [
      'assets/fonts/Roboto-Regular.ttf',
      'assets/fonts/Roboto-Italic.ttf',
      'assets/fonts/Roboto-Medium.ttf',
      'assets/fonts/Roboto-Bold.ttf',
    ]);
    await _loadFont('MaterialIcons', [
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ]);
  });

  testWidgets('ekran görüntüleri', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final products = (await tester.runAsync(
      () => ProductRepository.instance.fetchProducts(),
    ))!;

    final cart = CartController();
    await tester.pumpWidget(MiniKatalogApp(cart: cart));
    await tester.pump();

    final context = tester.element(find.byType(Scaffold).first);
    await tester.runAsync(() async {
      for (final path in [
        'assets/images/banner.png',
        ...products.map((p) => p.image),
      ]) {
        await precacheImage(AssetImage(path), context);
      }
    });
    await tester.pumpAndSettle();

    Future<void> shot(String name) async {
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('../../screenshots/$name.png'),
      );
    }

    // 1) Ana sayfa
    await shot('01_ana_sayfa');

    // 2) Ürün listesi (GridView) - "Tümünü gör"
    await tester.tap(find.text('Tümünü gör'));
    await shot('02_urun_listesi');

    // 3) Kategori filtresi + arama
    await tester.scrollUntilVisible(
      find.text('Ses'),
      150,
      scrollable: find.descendant(
        of: find.byType(CategoryChips),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.tap(find.text('Ses'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'home');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    FocusManager.instance.primaryFocus?.unfocus();
    await shot('03_arama_ve_filtre');

    // 4) Ürün detayı (Route Arguments ile)
    await tester.tap(find.text('Nova Home Mini'));
    await shot('04_urun_detayi');
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await shot('05_urun_detayi_ozellikler');
    await tester.drag(find.byType(ListView).last, const Offset(0, 500));
    await tester.pumpAndSettle();

    // 5) Sepete ekle -> state güncellenir
    await tester.tap(find.text('Sepete Ekle'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('../../screenshots/06_sepete_eklendi.png'),
    );
    ScaffoldMessenger.of(tester.element(find.byType(Scaffold).last))
        .hideCurrentSnackBar();
    await tester.pumpAndSettle();

    // Birkaç ürün daha ekle
    cart.add(products[0]);
    cart.add(products[3]);
    cart.add(products[3]);
    await tester.pumpAndSettle();

    // 6) Sepet
    await tester.tap(find.byTooltip('Sepet').last);
    await shot('07_sepet');

    // 7) Boş sepet
    cart.clear();
    await shot('08_bos_sepet');
  });
}

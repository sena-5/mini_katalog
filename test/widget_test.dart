import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart_manager.dart';
import 'package:mini_katalog/models/product.dart';

void main() {
  group('Product model', () {
    test('fromJson and toJson round-trip preserves fields and derives asset', () {
      final json = <String, dynamic>{
        'id': 20,
        'name': 'HomePod Mini',
        'tagline': 'Color-pop.',
        'description': 'Compact smart speaker with 360-degree audio.',
        'price': '\$99',
        'currency': 'USD',
        'image': 'https://wantapi.com/assets/images/homepod_mini.png',
        'specs': <String, dynamic>{
          'size': '3.3 inches',
          'audio': '360-degree',
          'colors': '5 colors',
        },
      };

      final product = Product.fromJson(json);

      expect(product.id, 20);
      expect(product.name, 'HomePod Mini');
      expect(product.priceValue, 99.0);
      expect(product.imageAsset, 'assets/images/homepod_mini.png');
      expect(product.category, 'Audio');
      expect(product.specs['size'], '3.3 inches');
      expect(product.toJson()['name'], 'HomePod Mini');
    });
  });

  group('CartManager', () {
    test('adds, increments, decrements, and formats total USD price', () {
      final cart = CartManager();
      const sample = Product(
        id: 1,
        name: 'iPhone 15 Pro',
        tagline: 'Titanium.',
        description: 'Pro smartphone.',
        price: '\$999',
        currency: 'USD',
        image: 'https://wantapi.com/assets/images/iphone.png',
        imageAsset: 'assets/images/iphone.png',
        specs: <String, String>{'chip': 'A17 Pro'},
      );

      cart.addProduct(sample);
      cart.addProduct(sample);
      expect(cart.totalItemCount, 2);
      expect(CartManager.formatUsd(cart.totalPrice), '\$1,998');

      cart.decrementOrRemove(sample.id);
      expect(cart.totalItemCount, 1);

      cart.decrementOrRemove(sample.id);
      expect(cart.items, isEmpty);
      cart.dispose();
    });
  });
}

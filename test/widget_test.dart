import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/data/cart_controller.dart';
import 'package:mini_katalog/data/product_repository.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/utils/format.dart';

const _sample = {
  'id': 1,
  'name': 'Nova X Akıllı Telefon',
  'tagline': 'Hafif gövde',
  'category': 'Telefon',
  'price': 34999,
  'rating': 4.8,
  'stock': 12,
  'image': 'assets/images/telefon.png',
  'description': 'Açıklama',
  'specs': {'Ekran': '6,1 inç'},
};

void main() {
  test('Product.fromJson ve toJson birbirini tamamlar', () {
    final product = Product.fromJson(_sample);
    expect(product.name, 'Nova X Akıllı Telefon');
    expect(product.price, 34999.0);
    expect(product.specs['Ekran'], '6,1 inç');

    final again = Product.fromJson(product.toJson());
    expect(again.id, product.id);
    expect(again.toJson(), product.toJson());
  });

  test('Sepet ekleme, azaltma ve toplam', () {
    final cart = CartController();
    final product = Product.fromJson(_sample);
    cart.add(product);
    cart.add(product);
    expect(cart.totalCount, 2);
    expect(cart.totalPrice, 69998.0);
    cart.decrease(product);
    expect(cart.quantityOf(product), 1);
    cart.decrease(product);
    expect(cart.items, isEmpty);
  });

  test('Arama ve kategori filtresi', () {
    final phone = Product.fromJson(_sample);
    final speaker = Product.fromJson({
      ..._sample,
      'id': 2,
      'name': 'Nova Home Mini',
      'category': 'Ses',
    });
    final list = [phone, speaker];
    expect(ProductRepository.filter(list, query: 'mini'), [speaker]);
    expect(ProductRepository.filter(list, category: 'Telefon'), [phone]);
    expect(ProductRepository.filter(list), list);
  });

  test('Fiyat biçimi', () {
    expect(formatPrice(34999), '34.999 ₺');
    expect(formatPrice(999), '999 ₺');
    expect(formatPrice(1234567), '1.234.567 ₺');
  });
}

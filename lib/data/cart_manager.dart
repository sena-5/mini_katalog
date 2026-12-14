import 'package:flutter/material.dart';
import '../models/product.dart';

/// Lightweight cart state holder built purely on Flutter's ValueNotifier
/// without any external state management package.
class CartManager {
  final ValueNotifier<List<CartItem>> itemsNotifier =
      ValueNotifier<List<CartItem>>(<CartItem>[]);

  List<CartItem> get items => itemsNotifier.value;

  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      items.fold<double>(0.0, (sum, item) => sum + item.totalPrice);

  int quantityOf(int productId) {
    for (final item in items) {
      if (item.product.id == productId) {
        return item.quantity;
      }
    }
    return 0;
  }

  void addProduct(Product product) {
    final updated = List<CartItem>.from(items);
    final index = updated.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      updated[index] = updated[index].copyWith(
        quantity: updated[index].quantity + 1,
      );
    } else {
      updated.add(CartItem(product: product, quantity: 1));
    }
    itemsNotifier.value = updated;
  }

  void decrementOrRemove(int productId) {
    final updated = List<CartItem>.from(items);
    final index = updated.indexWhere((item) => item.product.id == productId);
    if (index < 0) return;

    if (updated[index].quantity > 1) {
      updated[index] = updated[index].copyWith(
        quantity: updated[index].quantity - 1,
      );
    } else {
      updated.removeAt(index);
    }
    itemsNotifier.value = updated;
  }

  void clear() {
    itemsNotifier.value = <CartItem>[];
  }

  void dispose() {
    itemsNotifier.dispose();
  }

  static String formatUsd(double amount) {
    final formatted = amount.round().toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => ',',
        );
    return '\$$formatted';
  }
}

import 'package:flutter/material.dart';
import 'product.dart';

class Cart {
  // Sepetteki ürünleri tutar
  static final List<Product> items = [];

  // Sepetteki değişiklikleri bildirir
  static final ValueNotifier<int> count = ValueNotifier<int>(0);

  // Sepete ürün ekler
  static void add(Product product) {
    items.add(product);
    count.value = items.length;
  }

  // Sepetten ürün siler
  static void remove(int index) {
    items.removeAt(index);
    count.value = items.length;
  }

  // Toplam sepet tutarını hesaplar
  static double get totalPrice {
    double total = 0;

    for (final product in items) {
      total += product.price;
    }

    return total;
  }
}
import 'package:flutter/foundation.dart';

import '../models/book.dart';

class CartItem {
  final Book book;
  int quantity;

  CartItem({required this.book, this.quantity = 1});

  double get lineTotal => book.price * quantity;
}

class CartModel extends ValueNotifier<List<CartItem>> {
  CartModel() : super(<CartItem>[]);

  void add(Book book) {
    final items = List<CartItem>.from(value);
    final index = items.indexWhere((it) => it.book.id == book.id);
    if (index >= 0) {
      items[index].quantity++;
    } else {
      items.add(CartItem(book: book));
    }
    value = items; // yeni liste referansı → dinleyiciler güncellenir
  }

  void increment(int bookId) {
    final items = List<CartItem>.from(value);
    final index = items.indexWhere((it) => it.book.id == bookId);
    if (index >= 0) {
      items[index].quantity++;
      value = items;
    }
  }

  void decrement(int bookId) {
    final items = List<CartItem>.from(value);
    final index = items.indexWhere((it) => it.book.id == bookId);
    if (index >= 0) {
      items[index].quantity--;
      if (items[index].quantity <= 0) {
        items.removeAt(index);
      }
      value = items;
    }
  }

  void remove(int bookId) {
    final items = List<CartItem>.from(value)
      ..removeWhere((it) => it.book.id == bookId);
    value = items;
  }

  void clear() {
    value = <CartItem>[];
  }

  int get itemCount => value.fold(0, (sum, it) => sum + it.quantity);

  double get totalPrice => value.fold(0.0, (sum, it) => sum + it.lineTotal);
}

// Uygulama genelinde tek sepet örneği (global singleton).
final CartModel cart = CartModel();

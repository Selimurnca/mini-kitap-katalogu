import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/book.dart';

class BookRepository {
  const BookRepository();

  Future<List<Book>> loadBooks() async {
    final raw = await rootBundle.loadString('assets/products.json');
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => Book.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

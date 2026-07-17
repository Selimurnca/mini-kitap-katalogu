import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../models/book.dart';
import '../state/cart.dart';
import '../widgets/cart_badge.dart';

class BookDetailScreen extends StatelessWidget {
  final Book? book;

  const BookDetailScreen({super.key, this.book});

  @override
  Widget build(BuildContext context) {
    // named route → Route Arguments; anonim route → constructor
    final Book b =
        book ?? ModalRoute.of(context)!.settings.arguments as Book;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(b.title),
        actions: const [CartBadge()],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Hero(
                tag: 'book-${b.id}',
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      b.image,
                      height: 280,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        height: 280,
                        width: 190,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.menu_book, size: 64),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(b.title,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(b.author,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: Colors.grey.shade600)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Chip(
                        label: Text(b.category),
                        visualDensity: VisualDensity.compact,
                      ),
                      const Spacer(),
                      Text('${b.price.toStringAsFixed(2)} ₺',
                          style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(height: 32),
                  Text('Açıklama',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(b.description,
                      style:
                          theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
                  const SizedBox(height: 90),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () {
                cart.add(b);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('"${b.title}" sepete eklendi'),
                    duration: const Duration(milliseconds: 1200),
                    action: SnackBarAction(
                      label: 'Sepete Git',
                      onPressed: () =>
                          Navigator.pushNamed(context, AppRoutes.cart),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Sepete Ekle'),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../data/book_repository.dart';
import '../models/book.dart';
import '../widgets/banner_view.dart';
import '../widgets/cart_badge.dart';
import '../widgets/rating_stars.dart';
import '../widgets/theme_toggle.dart';
import 'book_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final BookRepository _repo = const BookRepository();
  late final Future<List<Book>> _future = _repo.loadBooks();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Kitap Kataloğu'),
        actions: const [ThemeToggle(), CartBadge()],
      ),
      body: FutureBuilder<List<Book>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Veri yüklenemedi: ${snapshot.error}'));
          }
          final books = snapshot.data ?? const <Book>[];
          final featured = books.where((b) => b.featured).toList();
          final categories = <String>{for (final b in books) b.category}.toList();
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const BannerView(),
              const SizedBox(height: 22),
              _sectionTitle('Kategoriler'),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in categories)
                    ActionChip(
                      label: Text(c),
                      onPressed: () => Navigator.pushNamed(
                          context, AppRoutes.catalog,
                          arguments: c),
                    ),
                ],
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _sectionTitle('Öne Çıkan Kitaplar'),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.catalog),
                    child: const Text('Tümünü Gör'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 290,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: featured.length,
                  itemBuilder: (context, index) {
                    final book = featured[index];
                    // anonim route (MaterialPageRoute) örneği
                    return _FeaturedCard(
                      book: book,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookDetailScreen(book: book),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.catalog),
                  icon: const Icon(Icons.grid_view_rounded),
                  label: const Text('Tüm Kataloğu Gör'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String text) => Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      );
}

class _FeaturedCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const _FeaturedCard({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Hero(
                tag: 'book-${book.id}',
                child: Image.asset(
                  book.image,
                  height: 195,
                  width: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 195,
                    width: 150,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.menu_book, size: 40),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 3),
            RatingStars(rating: book.rating, size: 13, showValue: true),
            const SizedBox(height: 3),
            Text('${book.price.toStringAsFixed(2)} ₺',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

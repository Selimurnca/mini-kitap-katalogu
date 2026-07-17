import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../data/book_repository.dart';
import '../models/book.dart';
import '../widgets/banner_view.dart';
import '../widgets/cart_badge.dart';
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
        actions: const [CartBadge()],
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
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const BannerView(),
              const SizedBox(height: 20),
              _SectionHeader(
                title: 'Öne Çıkan Kitaplar',
                onAction: () =>
                    Navigator.pushNamed(context, AppRoutes.catalog),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: featured.length,
                  itemBuilder: (context, index) {
                    final book = featured[index];
                    return _FeaturedCard(
                      book: book,
                      // anonim route (MaterialPageRoute) örneği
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
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.catalog),
                  icon: const Icon(Icons.grid_view),
                  label: const Text('Tüm Kataloğu Gör'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onAction;

  const _SectionHeader({required this.title, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(onPressed: onAction, child: const Text('Tümünü Gör')),
      ],
    );
  }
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
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Hero(
                tag: 'book-${book.id}',
                child: Image.asset(
                  book.image,
                  height: 180,
                  width: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 180,
                    width: 140,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.menu_book, size: 40),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(book.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600)),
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

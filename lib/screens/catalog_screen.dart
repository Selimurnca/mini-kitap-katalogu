import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../data/book_repository.dart';
import '../models/book.dart';
import '../widgets/book_card.dart';
import '../widgets/cart_badge.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final BookRepository _repo = const BookRepository();
  List<Book> _all = const [];
  bool _loading = true;
  String? _error;
  String _query = '';
  String _category = 'Tümü';
  bool _argsApplied = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Ana sayfadaki kategori chip'inden gelen başlangıç filtresi (Route Arguments).
    if (!_argsApplied) {
      final arg = ModalRoute.of(context)?.settings.arguments;
      if (arg is String) _category = arg;
      _argsApplied = true;
    }
  }

  Future<void> _load() async {
    try {
      final books = await _repo.loadBooks();
      setState(() {
        _all = books;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  List<String> get _categories {
    final set = <String>{for (final b in _all) b.category};
    return ['Tümü', ...set];
  }

  List<Book> get _filtered {
    final q = _query.toLowerCase().trim();
    return _all.where((b) {
      final okCategory = _category == 'Tümü' || b.category == _category;
      final okQuery = q.isEmpty ||
          b.title.toLowerCase().contains(q) ||
          b.author.toLowerCase().contains(q);
      return okCategory && okQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog'),
        actions: const [CartBadge()],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text('Veri yüklenemedi: $_error'))
              : Column(
                  children: [
                    _searchField(),
                    _categoryChips(),
                    Expanded(child: _grid()),
                  ],
                ),
    );
  }

  Widget _searchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Kitap veya yazar ara...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          isDense: true,
        ),
        onChanged: (v) => setState(() => _query = v),
      ),
    );
  }

  Widget _categoryChips() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          return ChoiceChip(
            label: Text(cat),
            selected: cat == _category,
            onSelected: (_) => setState(() => _category = cat),
          );
        },
      ),
    );
  }

  Widget _grid() {
    final items = _filtered;
    if (items.isEmpty) {
      return const Center(child: Text('Sonuç bulunamadı.'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.55,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final book = items[index];
        return BookCard(
          book: book,
          // Route Arguments ile kitabı detaya taşır
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.detail,
            arguments: book,
          ),
        );
      },
    );
  }
}

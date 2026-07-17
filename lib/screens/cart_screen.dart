import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../state/cart.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: ValueListenableBuilder<List<CartItem>>(
        valueListenable: cart,
        builder: (context, items, _) {
          if (items.isEmpty) {
            return _emptyState(context);
          }
          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const Divider(height: 20),
                  itemBuilder: (context, index) =>
                      _cartTile(context, items[index]),
                ),
              ),
              _summaryBar(context),
            ],
          );
        },
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 96, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          const Text('Sepetiniz boş',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Kataloğa göz atıp kitap ekleyin.',
              style: TextStyle(color: Colors.grey.shade600)),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.catalog),
            child: const Text('Kataloğa Git'),
          ),
        ],
      ),
    );
  }

  Widget _cartTile(BuildContext context, CartItem item) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            item.book.image,
            width: 54,
            height: 72,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: 54,
              height: 72,
              color: Colors.grey.shade300,
              child: const Icon(Icons.menu_book),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(item.book.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
              const SizedBox(height: 4),
              Text('${item.lineTotal.toStringAsFixed(2)} ₺',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Row(
          children: [
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.remove_circle_outline),
              onPressed: () => cart.decrement(item.book.id),
            ),
            Text('${item.quantity}',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.add_circle_outline),
              onPressed: () => cart.increment(item.book.id),
            ),
          ],
        ),
      ],
    );
  }

  Widget _summaryBar(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Toplam',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Text('${cart.totalPrice.toStringAsFixed(2)} ₺',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary)),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => _checkout(context),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Siparişi Tamamla'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _checkout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sipariş Alındı'),
        content: Text(
            'Toplam ${cart.totalPrice.toStringAsFixed(2)} ₺ tutarındaki '
            'siparişiniz alındı. (Simülasyon)'),
        actions: [
          TextButton(
            onPressed: () {
              cart.clear();
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}

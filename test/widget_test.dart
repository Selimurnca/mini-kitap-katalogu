import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Uygulama açılır ve ana başlığı gösterir', (tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    expect(find.text('Mini Kitap Kataloğu'), findsWidgets);
  });
}

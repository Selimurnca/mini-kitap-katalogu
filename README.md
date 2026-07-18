# Mini Kitap Kataloğu

Flutter ile geliştirilmiş, tamamen `material.dart` ile yazılmış (pub.dev'den ek paket **yok**) modern bir kitap kataloğu uygulaması. Yerel JSON verisinden beslenir; ürün listesi, detay, arama/filtreleme, sepet simülasyonu ve karanlık tema içerir.

## Demo

![Uygulama akışı](screenshots/demo.gif)

## Ekran Görüntüleri

| Ana Sayfa | Katalog | Kitap Detayı |
|:--:|:--:|:--:|
| ![Ana Sayfa](screenshots/1_home.png) | ![Katalog](screenshots/2_catalog.png) | ![Detay](screenshots/3_detail.png) |
| **Sepet** | **Arama & Filtre** | **Karanlık Tema** |
| ![Sepet](screenshots/4_cart.png) | ![Arama](screenshots/5_search.png) | ![Karanlık tema](screenshots/6_dark.png) |

## Öne Çıkanlar

- **Özgün görsel kimlik** — programatik üretilmiş, gradyanlı ve serif tipografili kitap kapakları; tutarlı bir Material 3 teması.
- **Aydınlık / karanlık tema** — AppBar'dan tek dokunuşla geçiş.
- **Üç navigasyon tekniği** — Named Routes, `MaterialPageRoute` ve **Route Arguments** ile ekranlar arası veri taşıma.
- **Anlık arama & filtre** — başlık/yazara göre arama ve türe göre filtreleme.
- **Zengin ürün bilgisi** — puan yıldızları, yayın yılı ve kategori.
- **Sepet simülasyonu** — ekle/çıkar, adet ve toplam tutar; `ValueNotifier` ile canlı güncellenen sepet rozeti.
- **Hero animasyonlu** kapak geçişleri.
- **Sıfır dış bağımlılık** — yalnızca `material.dart`.

## Mimari

Katmanlı ve sade bir yapı:

```
lib/
├── main.dart            # MaterialApp, tema, named routes tablosu
├── theme.dart           # Açık/koyu tema + tema modu durumu (ValueNotifier)
├── app_routes.dart      # Route adı sabitleri
├── models/book.dart     # Book modeli + fromJson/toJson
├── data/                # products.json'u okuyan repository (JSON simülasyonu)
├── state/cart.dart      # ValueNotifier tabanlı global sepet
├── screens/             # home · catalog · book_detail · cart
└── widgets/             # book_card · banner_view · cart_badge · rating_stars · theme_toggle
```

- **Veri:** `assets/products.json`, `rootBundle` ile okunup `Book.fromJson` ile modele dönüştürülür — ağ çağrısı yoktur (yönergedeki JSON simülasyonu).
- **State yönetimi:** Sepet ve tema, yerleşik `ValueNotifier` + `ValueListenableBuilder` ile yönetilir; ek bir state paketi kullanılmaz.
- **Görseller:** Kitap kapakları ve banner, Python/Pillow ile üretilmiş yerel `Image.asset` görselleridir (telifsiz).

## Kullanılan Sürüm

Flutter 3.44.6 (stable) · Dart 3.12.2 · Android (Pixel 6 emülatöründe test edildi)

## Çalıştırma

```bash
git clone https://github.com/Selimurnca/<repo-adi>.git
cd mini_katalog
flutter pub get
flutter run
```

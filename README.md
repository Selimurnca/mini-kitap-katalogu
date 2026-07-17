# Mini Kitap Kataloğu

Flutter (`material.dart`) ile yazılmış, yerel JSON verisinden beslenen basit bir kitap kataloğu uygulaması: ürün listesi, ürün detayı ve sepet simülasyonu.

## Ekran Görüntüleri

| Ana Sayfa | Katalog | Detay | Sepet | Arama |
|:--:|:--:|:--:|:--:|:--:|
| ![Ana Sayfa](screenshots/1_home.png) | ![Katalog](screenshots/2_catalog.png) | ![Detay](screenshots/3_detail.png) | ![Sepet](screenshots/4_cart.png) | ![Arama](screenshots/5_search.png) |

## Özellikler

- GridView kitap listesi, ürün detayı ve sepet simülasyonu
- Navigator (named routes + Route Arguments) ile sayfa geçişleri
- Book modeli (fromJson/toJson) + yerel `assets/products.json`
- Başlık/yazar araması ve türe göre filtreleme
- Sadece `material.dart`; ek paket yok

## Kullanılan Sürüm

Flutter 3.44.6 (stable) · Dart 3.12.2

## Çalıştırma

```bash
flutter pub get
flutter run
```

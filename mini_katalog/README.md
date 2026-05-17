# Mini Katalog

Flutter Günlük Eğitim kapsamında geliştirilen **Mini Katalog Uygulaması**. Ürünleri grid görünümünde listeler, detay sayfasına geçiş yapar ve basit bir sepet simülasyonu sunar.

## Özellikler

- Ana sayfa (banner, sepet rozeti)
- `GridView` ile ürün kartları
- Ürün detay ekranı (`Route Arguments`)
- Named Routes ve `Navigator` geçişleri
- JSON simülasyonu (`assets/data/products.json`)
- Arama ve kategori filtreleme
- Sepete ekleme ile basit state güncelleme

## Kullanılan Flutter Sürümü

- **Flutter:** 3.35.6 (stable)
- **Dart:** 3.9.2

## Gereksinimler

- Flutter SDK
- Android Studio / VS Code
- Android Emulator veya fiziksel cihaz
- İnternet bağlantısı (banner ve ürün görselleri için)

## Kurulum ve Çalıştırma

```bash
cd mini_katalog
flutter pub get
flutter run
```

Windows için:

```bash
flutter run -d windows
```

## Proje Yapısı

```
lib/
  main.dart                 # Uygulama girişi, tema, route tanımları
  models/product.dart       # Ürün modeli (fromJson / toJson)
  services/product_service.dart
  screens/
    home_screen.dart
    product_list_screen.dart
    product_detail_screen.dart
  state/cart_state.dart     # Sepet state (InheritedWidget)
  widgets/product_card.dart
assets/data/products.json   # Eğitim amaçlı ürün verisi
```

## Veri Kaynakları

- Banner: https://wantapi.com/assets/banner.png
- Ürün verisi: `assets/data/products.json` (wantapi.com/products.php simülasyonu)

## Ekran Görüntüleri

Ekran görüntülerini `screenshots/` klasörüne ekleyin:

- `home.png` — Ana sayfa
- `products.png` — Ürün listesi
- `detail.png` — Ürün detayı

## Not

Bu proje eğitim amaçlıdır; ekstra üçüncü parti paket kullanılmamıştır (yalnızca `material.dart` ve Flutter SDK).

# Mini Katalog Uygulaması

Flutter Günlük Eğitim – Proje Yönergesi kapsamında geliştirilen, yalnızca Flutter'ın yerleşik `material.dart` kütüphanesi kullanılarak hazırlanmış temel seviye mobil ürün kataloğu uygulamasıdır.

## Özellikler

- **Keşfet (Discover) Ekranı:** Banner görseli, anlık ürün arama çubuğu, kategori filtreleme (`All`, `iPhone`, `Mac`, `iPad`, `Watch`, `Vision`, `Audio`) ve `GridView.builder` ile 2 sütunlu ürün kartları.
- **Ürün Detay Ekranı:** Named Routes ve **Route Arguments** ile seçili ürün verisinin taşınması; büyük ürün görseli (`Hero` geçişi), açıklama, dinamik teknik özellik kartları (`Specifications`) ve sepete ekleme.
- **Sepet (Cart) Ekranı:** Dolu ve boş sepet durumları, `ListView.separated` ile sepet ürün listesi, adet güncelleme/çıkarma, toplam tutar hesaplama ve simüle edilmiş sipariş onayı (`Checkout`).
- **Veri Modeli ve Asset Yönetimi:** `fromJson` / `toJson` destekli `Product` model sınıfı, yerel JSON (`assets/data/products.json`) okuma ve `Image.asset` ile yerel görsel yönetimi.
- **Ekstra Paket Yok:** Yalnızca `package:flutter/material.dart` ve Dart çekirdek kütüphaneleri kullanılmıştır.

## Kullanılan Flutter Sürümü

- **Flutter SDK:** 3.x (Material 3 uyumlu)
- **Dart SDK:** `>=3.2.0 <4.0.0`

## Proje Klasör Yapısı

```text
mini_katalog/
├── assets/
│   ├── data/
│   │   └── products.json          # Demo ürün verileri (20 ürün)
│   └── images/
│       ├── banner.png             # Ana sayfa banner görseli
│       └── *.png                  # Ürün görselleri
├── lib/
│   ├── main.dart                  # Uygulama giriş noktası ve Named Routes
│   ├── data/
│   │   ├── cart_manager.dart      # ValueNotifier tabanlı sepet state yönetimi
│   │   └── product_repository.dart # JSON asset okuma servisi
│   ├── models/
│   │   └── product.dart           # Product ve CartItem modelleri (fromJson/toJson)
│   ├── screens/
│   │   ├── discover_screen.dart   # Ana sayfa / ürün listesi
│   │   ├── product_detail_screen.dart # Ürün detay ekranı
│   │   └── cart_screen.dart       # Sepet ekranı (dolu / boş)
│   └── widgets/
│       ├── product_card.dart      # GridView ürün kartı bileşeni
│       └── spec_box.dart          # Teknik özellik kutucuğu bileşeni
├── test/
│   └── widget_test.dart           # Model ve sepet birim testleri
├── screenshots/                   # Uygulama ekran görüntüleri için klasör
├── pubspec.yaml
└── README.md
```

## Çalıştırma Adımları

1. Depoyu klonlayın:
   ```bash
   git clone https://github.com/sena-5/mini_katalog.git
   cd mini_katalog
   ```
2. Platform klasörlerini (`android/`, `ios/`, `web/`) yerel Flutter sürümünüze göre oluşturun (ilk çalıştırmada gereklidir):
   ```bash
   flutter create .
   ```
3. Bağımlılıkları hazırlayın:
   ```bash
   flutter pub get
   ```
4. Uygulamayı bağlı cihazda, emülatörde veya Chrome üzerinde çalıştırın:
   ```bash
   flutter run
   ```
5. Birim testlerini çalıştırmak için:
   ```bash
   flutter test
   ```

## Kullanılan Demo Veri Kaynakları

Eğitim ve demo amaçlı kullanılmıştır; gerçek bir e-ticaret altyapısını temsil etmez:
- Banner görseli: `https://wantapi.com/assets/banner.png`
- Ürün verileri ve görselleri: `https://wantapi.com/products.php`

## Ekran Görüntüleri

Uygulama bir Flutter ortamında (Android Emulator, fiziksel cihaz veya Chrome) çalıştırıldığında alınan ekran görüntüleri `screenshots/` klasörüne eklenebilir.

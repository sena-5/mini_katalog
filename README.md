# Mini Katalog Uygulaması

Flutter ile geliştirilmiş, eğitim amaçlı basit bir ürün kataloğu uygulaması. Ana sayfada banner ve öne çıkan ürünler, ürün listesinde GridView ile kartlar, arama ve kategori filtresi, ürün detay sayfası ve sepet simülasyonu bulunur. Yönerge gereği yalnızca `material.dart` kullanılmış, ekstra paket eklenmemiştir.

## Kullanılan Flutter sürümü

- Flutter **3.50.4** (stable kanal)
- Dart **3.14.4**

## Özellikler

- **Ana sayfa:** başlık, arama kutusu, banner görseli (`Image.asset`), kategori çipleri ve öne çıkan ürünler (`GridView.builder`)
- **Ürün listesi:** `GridView.builder` ile ürün kartları, anlık arama ve kategoriye göre filtreleme
- **Ürün detayı:** büyük görsel (Hero animasyonu), açıklama, özellikler ve "Sepete Ekle" butonu
- **Sepet (simülasyon):** adet artırma/azaltma, toplam tutar, "Siparişi Tamamla" (gerçek ödeme yapılmaz)
- **Navigasyon:** `Navigator.push / pop`, isimli rotalar (Named Routes) ve sayfalar arası veri taşıma (Route Arguments)
- **Veri:** `assets/data/products.json` dosyasından okunan JSON simülasyonu, `Product.fromJson / toJson`
- **State:** Flutter'ın kendi `ChangeNotifier` + `InheritedNotifier` yapısıyla sepet durumu (ek paket yok)
- **Tema:** Material 3 tabanlı basit uygulama teması (`lib/theme/app_theme.dart`)

## Klasör yapısı

```
lib/
├── main.dart                  # Uygulama girişi, tema ve rotalar
├── routes.dart                # Named Routes + Route Arguments
├── data/
│   ├── product_repository.dart  # JSON'dan ürün okuma, arama/filtre
│   └── cart_controller.dart     # Sepet state'i (simülasyon)
├── models/
│   ├── product.dart           # Ürün modeli (fromJson / toJson)
│   └── cart_item.dart
├── screens/
│   ├── home_screen.dart       # Ana sayfa
│   ├── product_list_screen.dart
│   ├── product_detail_screen.dart
│   └── cart_screen.dart
├── theme/app_theme.dart
├── utils/format.dart          # Fiyat biçimlendirme (34.999 ₺)
└── widgets/                   # Ürün kartı, sepet butonu, arama, kategori çipleri
assets/
├── data/products.json         # Ürün verisi (JSON simülasyonu)
├── images/                    # Banner ve ürün görselleri
└── fonts/                     # Roboto yazı tipi
screenshots/                   # Uygulama ekran görüntüleri
test/                          # Birim testleri
tool/screenshots/              # Ekran görüntüsü üreten test
```

## Çalıştırma adımları

1. Flutter SDK'yı kurun ve kurulumu kontrol edin:
   ```bash
   flutter doctor
   ```
2. Projeyi indirin ve klasöre girin:
   ```bash
   git clone https://github.com/sena-5/mini_katalog.git
   cd mini_katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Bir Android emülatörü açın (Android Studio > Device Manager) ya da fiziksel cihaz bağlayın, sonra çalıştırın:
   ```bash
   flutter run
   ```
   Tarayıcıda denemek için: `flutter run -d chrome`

### Test ve kontrol

```bash
flutter analyze
flutter test
```

Ekran görüntülerini yeniden üretmek için (emülatör gerekmez):

```bash
flutter test tool/screenshots/screenshot_test.dart --update-goldens
```

## Ekran görüntüleri

| Ana sayfa | Ürün listesi | Arama ve filtre | Ürün detayı |
|---|---|---|---|
| ![Ana sayfa](screenshots/01_ana_sayfa.png) | ![Ürün listesi](screenshots/02_urun_listesi.png) | ![Arama ve filtre](screenshots/03_arama_ve_filtre.png) | ![Ürün detayı](screenshots/04_urun_detayi.png) |

| Özellikler | Sepete eklendi | Sepet | Boş sepet |
|---|---|---|---|
| ![Özellikler](screenshots/05_urun_detayi_ozellikler.png) | ![Sepete eklendi](screenshots/06_sepete_eklendi.png) | ![Sepet](screenshots/07_sepet.png) | ![Boş sepet](screenshots/08_bos_sepet.png) |

## Veri kaynağı hakkında not

Yönergede demo amaçlı `https://wantapi.com/products.php` adresi ve alternatif olarak Fake Store API / DummyJSON önerilmektedir. Bu projede uygulamanın internetsiz de çalışması için aynı yapıda bir ürün listesi `assets/data/products.json` dosyasında tutulur ve `ProductRepository` içinde kısa bir gecikmeyle okunarak API çağrısı simüle edilir. Ürünler ve görseller eğitim amaçlı hazırlanmış örneklerdir; gerçek bir e-ticaret altyapısını temsil etmez.

Not: Flutter 3.47 ve sonrasında `package:flutter/material.dart` içe aktarımı analizde "deprecated" bilgisi verir. Yönerge `material.dart` kullanımını ve ekstra paket kullanmamayı istediği için bu içe aktarım korunmuş, ilgili satırlarda uyarı gizlenmiştir.

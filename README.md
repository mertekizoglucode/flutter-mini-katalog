# Mini Katalog Uygulaması

Flutter Günlük Eğitim programı kapsamında temel mobil uygulama geliştirme prensiplerini (widget ağacı, sayfa geçişleri, Route Arguments, JSON veri modelleme, asset yönetimi ve `setState` tabanlı sepet simülasyonu) uygulamak amacıyla geliştirilmiş **Mini Katalog Uygulaması**.

> **Not:** Eğitim kapsamı gereği projede hiçbir 3. parti pub paketi eklenmemiştir; uygulama yalnızca Flutter'ın varsayılan `material.dart` kütüphanesi ile geliştirilmiştir.

## Kullanılan Flutter ve Dart Sürümü

- **Flutter SDK:** `3.44.0` (stable)
- **Dart SDK:** `3.12.0`

## Özellikler

- **Ana Sayfa (`HomeScreen`):** `Image.asset` ile banner görünümü, kategori kısayolları ve `ListView.builder` + `Card` + `ListTile` ile öne çıkan ürünler listesi.
- **Ürün Kataloğu (`ProductListScreen`):** Gerçek zamanlı arama, kategori filtreleme ve `GridView.builder` ile kart tabanlı ürün görünümü.
- **Ürün Detayı (`ProductDetailScreen`):** **Named Routes** ve **Route Arguments** üzerinden aktarılan ürün bilgileri (görsel, slogan, açıklama, teknik özellikler) ve `setState` tabanlı sepete ekleme.
- **Sepet Simülasyonu (`CartScreen`):** Sepete eklenen ürünleri listeleme, adet artırma/azaltma, sepeti temizleme, toplam tutar hesaplama ve demo sipariş onay diyaloğu.
- **JSON Simülasyonu & Asset Yönetimi:** `assets/data/products.json` dosyasının `rootBundle` ve `Product.fromJson` / `toJson` metotlarıyla okunması, tüm görsellerin `assets/images/` altından `Image.asset` ile yüklenmesi.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Kataloğu | Ürün Detayı | Sepetim |
| :---: | :---: | :---: | :---: |
| ![Ana Sayfa](screenshots/01_home.png) | ![Ürün Kataloğu](screenshots/02_catalog.png) | ![Ürün Detayı](screenshots/03_detail.png) | ![Sepetim](screenshots/04_cart.png) |

## Proje Klasör Yapısı

```text
lib/
├── main.dart                     # Uygulama giriş noktası ve Named Routes tanımı
├── routes.dart                   # Route sabitleri
├── theme/
│   └── app_theme.dart            # Basit Material 3 UI teması
├── models/
│   ├── product.dart              # Product modeli (fromJson / toJson, Null Safety)
│   └── cart_item.dart            # Sepet kalemi modeli
├── data/
│   ├── product_repository.dart   # JSON asset okuma simülasyonu
│   └── cart_manager.dart         # Bellek içi sepet durumu yöneticisi
├── screens/
│   ├── home_screen.dart          # Ana sayfa
│   ├── product_list_screen.dart  # Arama, filtreleme ve GridView katalog ekranı
│   ├── product_detail_screen.dart# Route Arguments kullanan ürün detay ekranı
│   └── cart_screen.dart          # Sepet simülasyonu ekranı
└── widgets/
    ├── product_card.dart         # GridView için yeniden kullanılabilir ürün kartı
    └── cart_badge_button.dart    # AppBar sepet ikon ve sayaç bileşeni

assets/
├── data/
│   └── products.json             # Eğitim amaçlı mock ürün verileri
└── images/
    ├── banner.png                # Ana sayfa banner görseli
    └── *.png                     # Ürün görselleri
```

## Çalıştırma Adımları

1. Depoyu bilgisayarınıza klonlayın:
   ```bash
   git clone https://github.com/mertekizoglucode/flutter-mini-katalog.git
   cd flutter-mini-katalog
   ```
2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Bir Android Emulator, fiziksel cihaz veya desteklenen bir hedef seçerek uygulamayı başlatın:
   ```bash
   flutter run
   ```
4. Statik analiz ve testleri çalıştırmak için:
   ```bash
   flutter analyze
   flutter test
   ```

## Veri Kaynakları ve Eğitim Amaçlı Açıklama

Bu projede kullanılan banner görseli (`https://wantapi.com/assets/banner.png`) ve ürün verileri (`https://wantapi.com/products.php`) yalnızca eğitim ve demo amaçlı mock verilerdir; gerçek bir e-ticaret altyapısını temsil etmez. Uygulamanın çevrimdışı ve kararlı çalışması için ilgili veriler ve görseller yerel `assets/` klasörüne dahil edilmiştir.

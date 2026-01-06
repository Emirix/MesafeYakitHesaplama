# Araç Yakıt Hesaplayıcı

Türkiye'deki şehirler arası yolculuklar için yakıt maliyeti hesaplama uygulaması.

## Özellikler

- 🗺️ 81 Türk ili arasında mesafe hesaplama
- ⛽ Yakıt tüketimi ve fiyat bazlı maliyet hesaplama
- ⏱️ Tahmini seyahat süresi
- 🎨 Modern, karanlık tema arayüz
- 📱 Mobil öncelikli tasarım
- 🔌 Çevrimdışı çalışma (internet bağlantısı gerektirmez)

## Kurulum

### Gereksinimler
- Flutter SDK (3.3.4 veya üzeri)
- Dart SDK
- Android Studio / Xcode (platform geliştirme için)

### Adımlar

1. Projeyi klonlayın:
```bash
git clone <repository-url>
cd arac_yakit
```

2. Bağımlılıkları yükleyin:
```bash
flutter pub get
```

3. Uygulamayı çalıştırın:
```bash
flutter run
```

## Kullanım

1. **Başlangıç ve Varış Noktası**: Dropdown menülerden şehirleri seçin
2. **Yakıt Tüketimi**: Aracınızın 100 km'de tükettiği yakıt miktarını girin (örn: 6.5 lt/100km)
3. **Yakıt Fiyatı**: Güncel yakıt fiyatını girin (örn: 42.50 ₺/lt)
4. **Hesapla**: "Maliyet Hesapla" butonuna tıklayın
5. **Sonuçlar**: Toplam maliyet, mesafe, süre ve detayları görüntüleyin

## Hesaplama Formülü

```dart
Yakıt İhtiyacı (litre) = (Mesafe / 100) × Yakıt Tüketimi
Toplam Maliyet (₺) = Yakıt İhtiyacı × Yakıt Fiyatı
Tahmini Süre (saat) = Mesafe / 100 (ortalama 100 km/s hız varsayımı)
```

## Proje Yapısı

```
lib/
├── main.dart                 # Uygulama giriş noktası
├── models/                   # Veri modelleri
│   ├── city.dart
│   ├── trip_input.dart
│   └── trip_result.dart
├── screens/                  # Ekranlar
│   ├── journey_planner_screen.dart
│   └── journey_results_screen.dart
├── services/                 # İş mantığı servisleri
│   ├── city_repository.dart
│   ├── distance_service.dart
│   └── trip_calculation_service.dart
└── theme/                    # Tema ve tasarım sistemi
    └── app_theme.dart
```

## Veri Kaynakları

- **Şehir Listesi**: Türkiye İstatistik Kurumu (TÜİK)
- **Mesafe Verileri**: Google Maps / TomTom (ana otoyol rotaları)
- **Son Güncelleme**: 2026-01-06

## Teknolojiler

- **Flutter**: UI framework
- **Material Design 3**: Tasarım sistemi
- **Google Fonts**: Plus Jakarta Sans, Noto Sans
- **Material Symbols Icons**: İkonlar
- **Intl**: Sayı ve tarih formatlama

## Lisans

Bu proje özel kullanım içindir.

## İletişim

Sorularınız için lütfen iletişime geçin.

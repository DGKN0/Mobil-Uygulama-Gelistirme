# WatchWorld

## Proje Açıklaması

WatchWorld, Flutter ve Dart kullanılarak geliştirilen bir saat katalog uygulamasıdır. Kullanıcılar farklı marka ve kategorilerdeki saatleri inceleyebilir, ürün arayabilir, kategoriye göre filtreleme yapabilir ve ürünleri sepete ekleyebilir.

## Geliştirici

Doğukan ARMAĞAN

## Kullanılan Teknolojiler

- Flutter 3.50.3
- Dart 3.14.3
- Material Design
- Visual Studio Code
- Android Studio
- JSON

## Uygulama Özellikleri

- 12 farklı saat modeli
- Ürün katalog ekranı
- Ürün detay ekranı
- Marka ve model arama
- Kategoriye göre filtreleme
- Sepete ürün ekleme ve silme
- Toplam sepet tutarını hesaplama
- JSON dosyasından ürün verilerini okuma
- Navigator ve Route Arguments ile sayfa geçişleri
- GridView ve ListView kullanımı
- Basit state yönetimi

## Proje Klasör Yapısı

- lib/models: Ürün ve sepet modelleri
- lib/screens: Ana sayfa, detay ve sepet ekranları
- lib/widgets: Ürün kartı bileşeni
- assets/images: Ürün görselleri
- assets/data: JSON ürün verileri
- test: Uygulama testleri

## Kurulum ve Çalıştırma

1. Projeyi bilgisayarınıza indirin.
2. Proje klasörünü Visual Studio Code ile açın.
3. Terminalde `flutter pub get` komutunu çalıştırın.
4. Android emülatörünü veya fiziksel cihazınızı başlatın.
5. Terminalde `flutter run` komutunu çalıştırın.

## Test İşlemleri

Kod analizi için `flutter analyze`, uygulama testi için `flutter test` komutları kullanılmıştır.

Ana sayfa testi başarıyla tamamlanmıştır.

## Projenin Amacı

Bu proje, Mobil Uygulama Geliştirme dersi kapsamında Flutter ile mobil uygulama geliştirme, JSON veri okuma, sayfalar arası veri aktarımı ve temel state yönetimi konularını uygulamak amacıyla hazırlanmıştır.

## Uygulama Ekran Görüntüleri

### Ana Sayfa ve Ürün Detayı

<img src="screenshots/ana_sayfa.png" width="250">
<img src="screenshots/urun_detay.png" width="250">

### Arama ve Kategori Filtreleme

<img src="screenshots/arama.png" width="250">
<img src="screenshots/filtreleme.png" width="250">

### Sepet Ekranları

<img src="screenshots/sepet.png" width="250">
<img src="screenshots/bos_sepet.png" width="250">
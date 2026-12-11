# Tech Stack — Aplikasi Catetin

Dokumen ini berisi daftar lengkap teknologi, SDK, library/package, arsitektur, database, serta alat bantu pengembangan yang digunakan pada aplikasi **Catetin** (`apk_catetin` v1.0.0+1), lengkap dengan tautan resmi untuk mengunduh atau melihat dokumentasinya.

---

## 1. Framework & Bahasa Pemrograman Utama

| Komponen | Versi yang Digunakan | Fungsi | Link Download / Resmi |
| :--- | :--- | :--- | :--- |
| **Flutter SDK** | `3.47.6` (Channel `stable`) | Framework utama untuk membangun UI multiplatform (Android & Web) dari satu basis kode | https://docs.flutter.dev/get-started/install |
| **Dart SDK** | `3.13.5` (Stable) | Bahasa pemrograman utama (sudah termasuk di dalam paket instalasi Flutter SDK) | https://dart.dev/get-dart |
| **Material Design 3** | Bawaan Flutter | Sistem desain UI modern (`ThemeData` Material 3) | https://m3.material.io/ |
| **Flutter DevTools** | `2.60.0` | Alat inspeksi UI, performa, dan debugging | https://docs.flutter.dev/tools/devtools |

---

## 2. Dependencies / Package Flutter (`pubspec.yaml`)

Seluruh package berikut dapat diunduh otomatis melalui perintah `flutter pub get` atau dilihat di [pub.dev](https://pub.dev/):

### A. State Management & Arsitektur
| Package | Versi | Fungsi | Link Download / Dokumentasi |
| :--- | :--- | :--- | :--- |
| **provider** | `^6.1.2` | State management (`MenuProvider`, `CartProvider`, `OrderProvider`) dengan pola ChangeNotifier | https://pub.dev/packages/provider |

### B. Database & Penyimpanan Lokal (Offline-First)
| Package | Versi | Fungsi | Link Download / Dokumentasi |
| :--- | :--- | :--- | :--- |
| **sqflite** | `^2.3.3+1` | Database SQLite lokal untuk Android (`catetin.db` berisi tabel `menus`, `orders`, `order_items`) | https://pub.dev/packages/sqflite |
| **sqflite_common_ffi** | `^2.3.3` | Dukungan SQLite FFI untuk lingkungan desktop / pengujian unit test | https://pub.dev/packages/sqflite_common_ffi |
| **sqflite_common_ffi_web** | `^0.4.3` | Adaptor SQLite untuk target Web (aplikasi juga memakai in-memory storage khusus saat berjalan di Web agar instan) | https://pub.dev/packages/sqflite_common_ffi_web |
| **path_provider** | `^2.1.4` | Mengambil direktori penyimpanan aplikasi perangkat secara aman | https://pub.dev/packages/path_provider |
| **path** | `^1.9.0` | Manipulasi dan penggabungan path file database | https://pub.dev/packages/path |

### C. UI, Font, Ikon & Format Data
| Package | Versi | Fungsi | Link Download / Dokumentasi |
| :--- | :--- | :--- | :--- |
| **google_fonts** | `^6.2.1` | Menggunakan font **Poppins** secara konsisten di seluruh layar aplikasi | https://pub.dev/packages/google_fonts |
| **cupertino_icons** | `^1.0.8` | Koleksi ikon bergaya iOS/Cupertino pelengkap Material Icons | https://pub.dev/packages/cupertino_icons |
| **intl** | `^0.19.0` | Format mata uang Rupiah (`Rp`), tanggal, dan waktu lokal Indonesia (`id_ID`) | https://pub.dev/packages/intl |

### D. Pengujian & Kualitas Kode (`dev_dependencies`)
| Package | Versi | Fungsi | Link Download / Dokumentasi |
| :--- | :--- | :--- | :--- |
| **flutter_test** | SDK Flutter | Framework unit test dan widget test bawaan Flutter | https://docs.flutter.dev/testing |
| **flutter_lints** | `^6.0.0` | Aturan analisis statis untuk menjaga kebersihan dan standar kode Dart/Flutter | https://pub.dev/packages/flutter_lints |

---

## 3. Arsitektur & Struktur Kode (`lib/`)

Aplikasi menggunakan **Repository Pattern** sederhana yang memisahkan logika UI, state, model data, dan akses database:

- `lib/core/` — Konfigurasi tema (`theme.dart`), konstanta database (`app_database.dart`), dan formatter (`currency_formatter.dart`).
- `lib/models/` — Model data (`JuiceMenu`, `OrderItem`, `OrderRecord`).
- `lib/data/` — Helper database (`database_helper.dart`) dan repository (`menu_repository.dart`, `order_repository.dart`) dengan dukungan *dual-engine* (SQLite di Android, in-memory di Web).
- `lib/providers/` — Pengelola state aplikasi (`MenuProvider`, `CartProvider`, `OrderProvider`).
- `lib/screens/` — Halaman utama (`SplashScreen`, `MainNavigation`, `CreateOrderScreen`, `ConfirmOrderScreen`, `ActiveQueueScreen`, `HistoryScreen`, `SettingsScreen`, `ManageMenuScreen`, `TransactionDetailScreen`).
- `lib/widgets/` — Komponen UI reusable (`JuiceCard`, `CustomizeSheet`, `MenuEditDialog`, `CurvedHeader`, `QueueOrderCard`, `EmptyStateWidget`).

---

## 4. Konfigurasi Build Android

Digunakan untuk mengompilasi aplikasi menjadi file instalasi Android (`.apk` / `.aab`):

| Komponen | Konfigurasi / Versi | Keterangan | Link Download / Resmi |
| :--- | :--- | :--- | :--- |
| **Android Studio & Android SDK** | Mengikuti `flutter.compileSdkVersion` & `flutter.targetSdkVersion` | SDK & emulator untuk kompilasi dan pengujian Android | https://developer.android.com/studio |
| **Java Development Kit (JDK)** | **Java 17** (`JavaVersion.VERSION_17`) | Versi JDK yang dikonfigurasi di `android/app/build.gradle.kts` | https://adoptium.net/temurin/releases/?version=17 |
| **Gradle (Kotlin DSL)** | `build.gradle.kts` | Sistem build Android dengan Kotlin JVM Target 17 | https://gradle.org/ |

---

## 5. Alat Bantu Web Server & Export Showcase UI

Alat tambahan yang digunakan di proyek ini untuk menjalankan preview web lokal dan mengekspor poster presentasi UI PNG:

| Alat / Package | Versi | Fungsi | Link Download / Resmi |
| :--- | :--- | :--- | :--- |
| **Node.js** | `v24.15.0` | Menjalankan server web lokal (`server.js` di port `8080`) dan skrip otomasi | https://nodejs.org/ |
| **Google Chrome** | Browser Desktop | Menjalankan preview web Flutter dan rendering screenshot headless | https://www.google.com/chrome/ |
| **puppeteer-core** | `^25.16.0` (`package.json`) | Mengotomatiskan pengambilan screenshot resolusi tinggi untuk showcase UI (`generate_showcase.js`) | https://www.npmjs.com/package/puppeteer-core |

---

## 6. Aset Lokal (`assets/images/`)

Aplikasi bersifat *offline-first* sehingga seluruh gambar produk disimpan secara lokal tanpa bergantung pada koneksi internet:
- Foto produk minuman studio (rasio 1:1, format PNG): `jus_alpukat.png`, `jus_mangga.png`, `jus_jeruk.png`, `jus_strawberry.png`, `jus_semangka.png`, `jus_melon.png`, `orange_squash.png`, `es_teh.png`.
- Aset branding & splash screen: `logo.png`, `splash_hero.png`, `splash_screen.png`.

---

## 7. Panduan Singkat Instalasi Ulang Proyek

Jika ingin menginstal dan menjalankan proyek ini di komputer baru:
1. Unduh dan pasang **Flutter SDK** (`3.47.6` atau lebih baru), **JDK 17**, **Android Studio**, dan **Node.js**.
2. Jalankan perintah berikut di folder proyek (`apk_catetin`):
   ```bash
   flutter pub get
   ```
3. Untuk menjalankan di Android / Emulator:
   ```bash
   flutter run
   ```
4. Untuk membangun file APK rilis:
   ```bash
   flutter build apk --release
   ```
5. Untuk membangun versi Web dan menjalankan preview lokal:
   ```bash
   flutter build web --release
   node server.js
   ```

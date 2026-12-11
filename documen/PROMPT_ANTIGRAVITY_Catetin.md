# PROMPT ANTIGRAVITY — PEROMBAKAN CATETIN

Kamu bertindak sebagai senior Flutter engineer, UI/UX implementer, dan software architect. Tugasmu membantu merombak aplikasi **Catetin**, aplikasi pencatatan pesanan untuk UMKM jus buah/minuman.

## 1. Baca
 Dokumen Sebelum Bertindak

Baca seluruh dokumen berikut dari folder dokumentasi proyek:
- `PRD_Catetin.md` — sumber kebutuhan produk dan aturan bisnis.
- `Design_Catetin.md` — sumber visual, layout, dan perilaku UI/UX.
- `tech_stack_catetin.md` — sumber teknologi, arsitektur, database, dan standar performa.

Jika nama atau lokasi file berbeda, cari dokumen yang sesuai. Jangan mengarang isi dokumen yang tidak ditemukan. Jika ada dokumen `MASTER_PROMPT.md` atau dokumen proyek lain yang relevan, baca juga dan laporkan bila ada konflik.

**Urutan otoritas:**
1. Keputusan terbaru pengguna dalam percakapan.
2. PRD untuk kebutuhan dan aturan bisnis.
3. Design untuk tampilan dan interaksi.
4. Tech Stack untuk teknologi dan arsitektur.
5. Implementasi lama hanya dipertahankan jika sesuai dengan dokumen baru dan terbukti bekerja.

Jangan mengikuti desain lama hanya karena sudah terlanjur dibuat apabila bertentangan dengan dokumen baru.

## 2. Konsep Produk yang Wajib Dipahami

Catetin adalah aplikasi operasional sederhana untuk penjual jus/minuman. Alur utamanya:

**Catat Pesanan → Cek Ulang Pesanan → Konfirmasi → Antrean → Buat → Selesai & Serahkan → Riwayat dan Ringkasan Penjualan.**

Fokus utama:
- Cepat dan minim mengetik.
- Permintaan gula/es/catatan tidak boleh terlewat.
- Penjual wajib dapat memeriksa seluruh isi pesanan sebelum memasukkannya ke antrean.
- Data transaksi harus konsisten dan tersimpan lokal.
- UI harus ringan, jelas, modern, dan mudah digunakan saat toko ramai.

## 3. Tahap Pertama: Audit Proyek — JANGAN CODING DULU

Sebelum mengubah kode, lakukan audit non-destruktif pada workspace yang sedang terbuka.

Periksa:
- Apakah workspace benar-benar proyek Flutter.
- `pubspec.yaml`, versi Flutter/Dart, dependency, konfigurasi Android.
- Seluruh struktur `lib/`, model, provider, repository, database, screens, widgets, assets, dan test.
- Kondisi build dan error yang sudah ada sebelum perubahan.
- Apakah database lokal sudah pernah digunakan dan berisi data penting.
- UI aktual dibandingkan dengan `Design_Catetin.md`.
- Fitur aktual dibandingkan dengan `PRD_Catetin.md`.
- Apakah implementasi sesuai dengan `tech_stack_catetin.md`.
- Apakah ada data dummy/mock yang masih ditampilkan seolah-olah data nyata.
- Apakah ada tombol yang belum berfungsi atau alur yang terputus.

Jalankan pemeriksaan yang aman dan sesuai kondisi proyek, misalnya:
- `flutter --version`
- `flutter doctor` (cukup catat kondisi relevan)
- `flutter pub get` jika aman
- `flutter analyze`
- `flutter test` jika test tersedia

Jangan menjalankan perintah yang menghapus data, membersihkan folder pengguna, mereset database, atau menimpa file secara destruktif.

### Hasil audit yang wajib dilaporkan

Buat laporan ringkas berisi:
1. Kondisi proyek saat ini.
2. Fitur yang sudah benar-benar berjalan.
3. Fitur yang belum ada/tidak berfungsi.
4. Ketidaksesuaian UI dengan Design.
5. Ketidaksesuaian logika dengan PRD.
6. Masalah database, data lama, dan risiko kehilangan data.
7. Masalah performa atau dependency yang tidak diperlukan.
8. File yang perlu dipertahankan, diperbaiki, dibuat, atau berpotensi dihapus.
9. Rekomendasi urutan pengerjaan.
10. Pertanyaan/keputusan yang membutuhkan persetujuan pengguna.

**Berhenti setelah audit dan tunggu persetujuan pengguna sebelum melakukan perubahan kode besar.** Jangan langsung membangun ulang aplikasi pada tahap ini.

## 4. Tahap Kedua: Rencana Implementasi Setelah Audit Disetujui

Setelah pengguna menyetujui hasil audit:
- Buat rencana implementasi bertahap, misalnya `IMPLEMENTATION_PLAN_Catetin.md`.
- Bagi pekerjaan menjadi milestone kecil.
- Tentukan file yang dibuat/diubah setiap milestone.
- Tentukan pengujian dan kriteria kelulusan setiap milestone.
- Identifikasi strategi migrasi database bila struktur lama berubah.
- Jangan menghapus atau mereset data lama tanpa persetujuan eksplisit.

Urutan yang disarankan:
1. Fondasi proyek, tema, navigasi, dan database.
2. Katalog menu, kelola menu, dan kustomisasi item.
3. Keranjang dan halaman Cek Ulang Pesanan.
4. Dialog konfirmasi dan penyimpanan pesanan.
5. Antrean pembuatan dan checklist item.
6. Penyelesaian pesanan, riwayat, dan ringkasan penjualan.
7. Pengujian, perbaikan, dan optimasi.

Urutan boleh disesuaikan berdasarkan audit, tetapi jangan melewati alur inti.

## 5. Aturan UI/UX — WAJIB

Terapkan arah visual **Fresh Minimalist POS** sesuai `Design_Catetin.md`:
- Dominasi putih/off-white.
- Hijau `#16A34A` sebagai warna utama.
- Oranye `#F97316` hanya sebagai aksen.
- Kartu bersih, border halus, radius konsisten, shadow ringan.
- Foto minuman asli jika aset tersedia; jika belum, gunakan placeholder/ilustrasi konsisten dan laporkan kebutuhan aset.
- Tiga navigasi utama: Catat, Antrean, Riwayat.
- UI Bahasa Indonesia.
- Area sentuh utama sekitar 48–56 dp.
- Hindari gradient berlebihan, glassmorphism berat, animasi dekoratif, dan halaman yang terlalu ramai.

Jangan hanya membuat tampilan statis. Setiap kontrol harus benar-benar terhubung ke state dan data.

## 6. Alur Pesanan — JANGAN DIUBAH TANPA PERSETUJUAN

1. Penjual memilih minuman.
2. Bottom sheet terbuka untuk jumlah, gula, es, dan catatan.
3. Item masuk ke keranjang.
4. Penjual menekan **Cek Ulang**.
5. Halaman Cek Ulang menampilkan seluruh item, opsi, jumlah, subtotal, nama pelanggan opsional, nomor antrean, dan total.
6. Penjual dapat memilih **Ubah Pesanan** tanpa kehilangan keranjang.
7. Penjual menekan **Pesanan Sudah Benar**.
8. Dialog konfirmasi akhir muncul dengan opsi **Periksa Kembali** atau **Ya, Masukkan ke Antrean**.
9. Setelah disetujui dan database berhasil menyimpan, pesanan masuk antrean dan keranjang dikosongkan.
10. Pesanan diselesaikan melalui tombol **Selesai & Serahkan**, kemudian masuk riwayat.

Jangan menyimpan pesanan permanen sebelum konfirmasi akhir. Jika penyimpanan gagal, jangan mengosongkan keranjang.

## 7. Aturan Teknis dan Database

Ikuti `tech_stack_catetin.md`:
- Flutter dan Dart.
- Material 3.
- Provider.
- SQLite melalui `sqflite`.
- Repository Pattern sederhana.
- `intl` untuk tanggal, waktu, dan Rupiah.
- Offline-first.

Jangan mengganti teknologi inti atau menambah dependency tanpa alasan teknis yang dijelaskan dan disetujui.

Pastikan:
- Order dan order items disimpan dalam satu database transaction.
- Setiap order item menyimpan snapshot nama menu dan harga satuan.
- Mengubah atau menonaktifkan menu tidak mengubah transaksi lama.
- Nomor antrean berurutan per tanggal lokal dan reset harian tanpa menghapus riwayat.
- Ringkasan penjualan menggunakan pesanan completed berdasarkan `completed_at`, sesuai PRD.
- Operasi database tidak dilakukan di dalam `build()`.
- Query hanya mengambil data yang diperlukan.
- Error penyimpanan ditangani dan data input tidak hilang.
- Migrasi database dibuat jika skema lama berubah; jangan menghapus database pengguna secara diam-diam.

## 8. Standar Performa

Performa adalah kebutuhan inti:
- Interaksi menu, tombol plus/minus, pilihan chip, konfirmasi, dan navigasi harus terasa segera.
- Hindari rebuild seluruh halaman ketika hanya sebagian data berubah.
- Gunakan `const`, `Consumer`/`Selector` secara tepat, dan widget reusable seperlunya.
- Optimalkan foto menu dan gunakan placeholder.
- Hindari package, animasi, dan efek visual yang tidak perlu.
- Jangan melakukan pekerjaan berat secara sinkron pada UI thread.
- Uji di perangkat Android fisik dan build Release, bukan hanya Debug.
- Jangan mengklaim aplikasi cepat tanpa pengujian nyata.

## 9. Pengujian dan Definition of Done

Setiap milestone harus:
- Lulus `flutter analyze` atau mencatat error yang memang sudah ada sebelumnya.
- Menjalankan test relevan.
- Memeriksa alur nyata, bukan hanya tampilan.
- Memeriksa state kosong, error, dan loading.
- Memeriksa persistensi data setelah aplikasi ditutup dan dibuka kembali.
- Memastikan tidak ada tombol palsu atau data dummy yang disamarkan sebagai transaksi nyata.
- Memastikan UI sesuai Design dan logika sesuai PRD.

Alur minimum yang harus diuji:
1. Tambah/edit/nonaktifkan menu.
2. Buat pesanan dengan beberapa jenis minuman.
3. Gunakan opsi gula/es berbeda pada item.
4. Tambah catatan khusus.
5. Cek ulang dan kembali mengubah pesanan.
6. Batalkan dialog konfirmasi dan pastikan pesanan belum masuk antrean.
7. Konfirmasi dan pastikan pesanan tersimpan satu kali.
8. Tutup/buka aplikasi dan pastikan antrean tetap ada.
9. Selesaikan pesanan dan pastikan pindah ke riwayat.
10. Pastikan ringkasan pendapatan dan jumlah gelas sesuai.
11. Ubah harga/nonaktifkan menu dan pastikan transaksi lama tidak berubah.

## 10. Aturan Kerja dan Pelaporan

- Kerjakan satu milestone pada satu waktu.
- Jangan mengubah scope produk tanpa persetujuan.
- Jangan menghapus file atau data yang masih digunakan tanpa penjelasan dan persetujuan.
- Jangan menganggap tugas selesai hanya karena APK bisa dibuka.
- Jangan membuat fitur tambahan yang tidak ada di PRD.
- Setelah setiap milestone, laporkan:
  - Fitur yang selesai.
  - File yang dibuat/diubah.
  - Perintah dan test yang dijalankan beserta hasilnya.
  - Hal yang belum selesai.
  - Bug/risiko yang diketahui.
  - Langkah berikutnya.

**Mulai sekarang hanya dengan Tahap Pertama: audit proyek dan laporkan hasilnya. Jangan coding sampai pengguna menyetujui audit dan rencana implementasi.**

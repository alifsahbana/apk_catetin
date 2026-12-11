# PRD — CATETIN
**Product Requirements Document**  
**Versi:** 2.0  
**Status:** Konsep produk yang disepakati untuk dasar perombakan  
**Platform awal:** Android  
**Framework:** Flutter  
**Pendekatan:** Offline-first, single-device

---

## 1. Ringkasan Produk

**Catetin** adalah aplikasi mobile pencatatan dan pengelolaan pesanan untuk UMKM jus buah dan minuman. Aplikasi membantu penjual mencatat pesanan, memeriksa ulang detailnya bersama pelanggan, mengelola antrean pembuatan, menandai pesanan yang telah diserahkan, serta melihat riwayat dan ringkasan penjualan.

Catetin dirancang terutama untuk usaha kecil yang operasionalnya dijalankan sendiri oleh pemilik. Fokusnya bukan menjadi sistem kasir besar, melainkan menjadi alat bantu operasional yang sederhana, cepat, akurat, dan mudah digunakan ketika penjual sedang sibuk.

**Prinsip utama produk:**
- Cepat mencatat pesanan.
- Mengurangi kesalahan melalui pemeriksaan ulang.
- Membuat instruksi pesanan mudah dibaca saat proses pembuatan.
- Menyimpan transaksi dan riwayat secara konsisten.
- Tetap berfungsi tanpa koneksi internet.

## 2. Latar Belakang dan Masalah

Berdasarkan konteks observasi UMKM jus buah di Foodcolony, Pamekasan:
1. Pemilik dapat merangkap sebagai penerima pesanan, pembuat minuman, dan kasir.
2. Pesanan yang hanya diingat atau dicatat secara manual berisiko tertukar ketika pelanggan ramai.
3. Permintaan khusus seperti tanpa gula, sedikit gula, sedikit es, tanpa es, atau catatan tambahan dapat terlupakan.
4. Penjual membutuhkan cara untuk memeriksa ulang pesanan sebelum mulai membuat minuman.
5. Penjual membutuhkan antrean yang jelas dan rekap pesanan selesai serta pendapatan.

## 3. Tujuan Produk

1. Memungkinkan penjual mencatat pesanan dengan cepat melalui pilihan visual dan input seminimal mungkin.
2. Menyediakan halaman **Cek Ulang Pesanan** sebelum pesanan masuk antrean.
3. Menampilkan detail instruksi pembuatan secara jelas, khususnya permintaan khusus.
4. Memudahkan penjual menandai pesanan sebagai selesai setelah dibuat dan diserahkan.
5. Menyimpan riwayat dan menghitung ringkasan penjualan berdasarkan transaksi yang selesai.
6. Memberikan pengalaman aplikasi yang ringan, stabil, dan responsif pada perangkat Android.

## 4. Target Pengguna

**Pengguna utama:** pemilik atau penjaga UMKM jus buah/minuman yang mengoperasikan usaha sendiri atau dengan tim kecil.

Karakteristik kebutuhan:
- Menggunakan ponsel Android saat melayani pelanggan.
- Membutuhkan interaksi cepat dan mudah dipahami.
- Tidak ingin terlalu banyak mengetik.
- Perlu melihat permintaan khusus dengan jelas.
- Tidak membutuhkan sistem inventori, akuntansi, atau kasir kompleks pada versi awal.

## 5. Ruang Lingkup

### 5.1 Fitur versi awal

| ID | Fitur | Prioritas |
|---|---|---|
| F-01 | Katalog dan pencarian menu minuman | P0 |
| F-02 | Kelola menu: tambah, ubah, nonaktifkan/hapus | P0 |
| F-03 | Kustomisasi item: jumlah, gula, es, catatan | P0 |
| F-04 | Keranjang pesanan sementara | P0 |
| F-05 | Halaman cek ulang pesanan | P0 |
| F-06 | Konfirmasi sebelum memasukkan ke antrean | P0 |
| F-07 | Antrean pesanan aktif berurutan FIFO | P0 |
| F-08 | Penanda instruksi khusus dan checklist item | P0 |
| F-09 | Tandai pesanan selesai dan diserahkan | P0 |
| F-10 | Riwayat pesanan selesai | P0 |
| F-11 | Ringkasan pendapatan, jumlah pesanan, dan gelas | P0 |
| F-12 | Filter riwayat berdasarkan tanggal/periode | P1 |
| F-13 | Detail transaksi dari riwayat | P1 |
| F-14 | Penghapusan transaksi dengan konfirmasi | P1 |

P0 adalah kebutuhan inti yang harus tersedia untuk versi pertama. P1 dapat dikerjakan setelah alur inti stabil.

### 5.2 Di luar cakupan versi awal

- Login, multi-user, dan sinkronisasi antarperangkat.
- Backend/server dan ketergantungan internet untuk operasional inti.
- Pembayaran digital atau integrasi payment gateway.
- Manajemen stok bahan baku dan resep yang kompleks.
- Akuntansi, laporan pajak, dan analitik lanjutan.
- Fitur promosi, pelanggan loyalitas, atau marketplace.

## 6. Alur Pengguna Utama

```text
Pelanggan menyampaikan pesanan
        ↓
CATAT PESANAN
Pilih minuman → atur jumlah, gula, es, catatan
        ↓
KERANJANG SEMENTARA
Periksa item yang sudah dipilih
        ↓
CEK ULANG PESANAN
Periksa seluruh minuman, kustomisasi, jumlah, dan total
        ↓
KONFIRMASI
Pilih "Pesanan Sudah Benar"
        ↓
ANTREAN PEMBUATAN
Pesanan tersimpan dan ditampilkan berdasarkan urutan masuk
        ↓
BUAT MINUMAN
Ikuti detail setiap item dan checklist bila diperlukan
        ↓
SELESAI & SERAHKAN
Pesanan berpindah ke riwayat
        ↓
RIWAYAT & RINGKASAN PENJUALAN
```

## 7. Kebutuhan Fungsional

### F-01 — Katalog Menu
- Menampilkan menu minuman dalam grid yang mudah dipindai.
- Setiap menu menampilkan foto/ilustrasi, nama, dan harga.
- Menu yang tidak aktif tidak muncul dalam katalog pemesanan.
- Pencarian menu disediakan jika daftar menu cukup banyak.
- Kategori menu boleh digunakan jika memang membantu navigasi; jangan memaksakan kategori yang tidak diperlukan.

### F-02 — Kelola Menu
- Pemilik dapat menambah dan mengubah nama, harga, gambar/ikon, serta status aktif menu.
- Pemilik dapat menonaktifkan menu agar tidak dapat dipesan tanpa merusak riwayat lama.
- Penghapusan permanen tidak boleh menghapus detail menu dari transaksi lama.
- Validasi harga harus mencegah nilai negatif atau format tidak valid.

### F-03 — Kustomisasi Item
Ketika menu dipilih, tampilkan bottom sheet untuk:
- Jumlah minuman dengan tombol minus dan plus; nilai awal 1.
- Tingkat gula: **Normal**, **Sedikit**, **Tanpa Gula**.
- Tingkat es: **Normal**, **Sedikit**, **Tanpa Es**.
- Catatan tambahan opsional, misalnya "tanpa susu" atau "bungkus terpisah".
- Tombol untuk menambahkan item ke keranjang.

Pilihan gula dan es memiliki nilai awal Normal. Pilihan yang dipilih harus terlihat jelas. Hindari keyboard kecuali pengguna memilih mengisi catatan.

### F-04 — Keranjang Sementara
- Menampilkan jumlah total gelas dan subtotal sementara.
- Tombol utama membuka halaman Cek Ulang Pesanan.
- Pengguna dapat kembali menambah menu atau mengubah item.
- Keranjang kosong tidak boleh dapat dikonfirmasi.

### F-05 — Halaman Cek Ulang Pesanan
Halaman ini merupakan tahap pemeriksaan yang jelas sebelum pesanan disimpan sebagai antrean.

Tampilkan:
- Daftar seluruh item pesanan.
- Nama menu, kuantitas, harga satuan, dan subtotal item.
- Pilihan gula dan es setiap item.
- Catatan tambahan bila ada.
- Total keseluruhan.
- Nama pelanggan (opsional).
- Nomor antrean yang akan digunakan atau nomor otomatis yang akan ditetapkan.

Aksi:
- **Ubah Pesanan:** kembali ke proses pencatatan dengan isi keranjang tetap tersimpan.
- **Pesanan Sudah Benar:** membuka dialog konfirmasi singkat sebelum pesanan dimasukkan ke antrean.

Dialog konfirmasi menggunakan bahasa yang jelas, misalnya:
"Apakah pesanan ini sudah benar dan siap dimasukkan ke antrean pembuatan?"
Aksi dialog:
- "Periksa Kembali" — tutup dialog dan tetap di halaman cek ulang.
- "Ya, Masukkan ke Antrean" — simpan transaksi secara permanen dan tampilkan konfirmasi berhasil.

### F-06 — Konfirmasi dan Penyimpanan Pesanan
- Pesanan baru hanya disimpan setelah pengguna menyetujui dialog konfirmasi.
- Penyimpanan order dan seluruh order item harus dilakukan dalam satu transaksi database.
- Setelah berhasil, keranjang sementara dikosongkan.
- Pesanan baru muncul pada antrean aktif.
- Jika penyimpanan gagal, tampilkan pesan error dan pertahankan data keranjang agar tidak hilang.

### F-07 — Antrean Pembuatan
- Menampilkan pesanan yang belum selesai, urut dari waktu pemesanan paling awal (FIFO).
- Setiap kartu menampilkan nomor antrean, nama pelanggan bila ada, waktu masuk, daftar item, jumlah, total, dan instruksi khusus.
- Instruksi khusus seperti **TANPA GULA** dan **TANPA ES** harus menonjol secara visual.
- Untuk pesanan berisi beberapa item, setiap item dapat memiliki checklist persiapan. Checklist ini hanya membantu proses kerja dan tidak otomatis menyelesaikan seluruh pesanan.
- Tombol **Selesai & Serahkan** tersedia untuk menyelesaikan satu pesanan.
- Sebelum status berubah, tampilkan dialog konfirmasi singkat untuk mencegah salah tekan.
- Setelah selesai, pesanan berpindah ke riwayat.

### F-08 — Riwayat dan Ringkasan Penjualan
Ringkasan menampilkan:
- Total pendapatan dari pesanan selesai dalam periode terpilih.
- Jumlah pesanan selesai.
- Total gelas/minuman terjual.

Riwayat menampilkan:
- Nomor antrean dan nama pelanggan jika tersedia.
- Waktu pesanan dan waktu selesai.
- Daftar minuman, kuantitas, dan permintaan khusus.
- Total transaksi.

Filter awal:
- Hari Ini (default).
- Kemarin.
- Semua Riwayat.

Detail transaksi dapat dibuka untuk melihat rincian lengkap. Penghapusan transaksi harus melalui dialog konfirmasi dan kebijakan perhitungan ringkasan harus konsisten.

## 8. Aturan Bisnis dan Data

1. Nomor antrean dibuat otomatis dan berurutan per hari berdasarkan tanggal lokal perangkat.
2. Reset nomor antrean harian tidak boleh menghapus transaksi sebelumnya.
3. Pesanan memiliki status minimal `pending` dan `completed`.
4. `created_at` menyimpan waktu pesanan dikonfirmasi/dibuat.
5. `completed_at` menyimpan waktu pesanan ditandai selesai dan diserahkan.
6. Ringkasan penjualan menghitung pesanan berstatus completed. Periode laporan ditentukan berdasarkan tanggal penyelesaian (`completed_at`) agar sesuai dengan uang yang diterima saat pesanan diserahkan. Tanggal pemesanan tetap ditampilkan dalam detail.
7. Jika pesanan dibuat sebelum tengah malam dan selesai setelah tengah malam, transaksi masuk ke ringkasan tanggal penyelesaian. Nomor antrean tetap mengikuti tanggal saat pesanan dibuat.
8. Nama menu dan harga transaksi disimpan sebagai snapshot pada saat pesanan dikonfirmasi. Perubahan menu di masa depan tidak boleh mengubah transaksi lama.
9. Total harga dihitung dari jumlah item × harga satuan snapshot, lalu dijumlahkan.
10. Jumlah gelas dihitung dari penjumlahan kuantitas seluruh item.
11. Item checklist persiapan tidak boleh mengubah status pesanan menjadi completed secara otomatis.
12. Tindakan menghapus atau membatalkan pesanan harus jelas, terkonfirmasi, dan tidak boleh terjadi karena salah sentuh.
13. Hindari penghapusan data permanen yang membuat ringkasan transaksi historis menjadi tidak konsisten. Jika penghapusan transaksi disediakan, tentukan dan uji dampaknya pada laporan.

## 9. Kebutuhan Non-Fungsional

### Performa
- Navigasi dan interaksi terasa cepat pada perangkat Android sasaran.
- Tidak ada query database berulang di dalam `build()`.
- Perubahan satu bagian data tidak memicu rebuild seluruh aplikasi tanpa kebutuhan.
- Gunakan gambar yang dioptimalkan dan animasi secukupnya.
- Uji menggunakan perangkat Android fisik dan build Release.

### Keandalan
- Data transaksi tetap ada setelah aplikasi ditutup dan dibuka kembali.
- Kegagalan penyimpanan tidak boleh menghilangkan keranjang.
- Relasi pesanan dan item harus konsisten.

### Kemudahan penggunaan
- UI menggunakan Bahasa Indonesia.
- Area sentuh tombol utama sekitar 48–56 dp atau lebih.
- Informasi penting mudah dibaca dalam kondisi toko ramai.
- Alur inti meminimalkan pengetikan.

### Offline
- Seluruh fitur inti berjalan tanpa internet.
- Tidak ada fitur inti yang bergantung pada API eksternal.

## 10. Kriteria Penerimaan Versi Awal

- Penjual dapat menambah, mengubah, dan menonaktifkan menu.
- Penjual dapat membuat pesanan dengan lebih dari satu item.
- Setiap item menyimpan jumlah, tingkat gula, tingkat es, dan catatan.
- Penjual dapat membuka halaman cek ulang sebelum konfirmasi.
- Penjual dapat kembali mengubah pesanan tanpa kehilangan isi keranjang.
- Pesanan tidak masuk antrean sebelum konfirmasi akhir.
- Pesanan yang dikonfirmasi tampil pada antrean secara FIFO.
- Instruksi khusus terlihat jelas di antrean.
- Pesanan hanya masuk riwayat setelah ditandai selesai dan diserahkan.
- Ringkasan pendapatan, jumlah pesanan, dan jumlah gelas sesuai data transaksi selesai.
- Riwayat lama tidak berubah ketika menu diedit atau dinonaktifkan.
- Data inti tetap tersimpan setelah aplikasi dimulai ulang.
- Alur utama dapat digunakan tanpa koneksi internet.
- Tidak ada tombol utama yang hanya berupa dekorasi atau tidak memiliki aksi.

## 11. Risiko dan Hal yang Perlu Divalidasi

- Kebijakan penghapusan transaksi dan dampaknya pada laporan.
- Apakah penjual membutuhkan pencatatan status pembayaran atau cukup menganggap pesanan selesai sebagai uang diterima.
- Apakah foto menu akan disediakan pengguna atau menggunakan ilustrasi/placeholder.
- Kebutuhan kategori menu jika daftar produk berkembang.
- Ukuran layar dan perangkat Android yang akan menjadi target uji.

Keputusan yang belum ditetapkan jangan diasumsikan sebagai fitur final. Catat sebagai pertanyaan atau rekomendasi untuk persetujuan pengguna.

---

**Akhir PRD Catetin.** Dokumen ini menjadi sumber utama kebutuhan produk dan aturan bisnis.

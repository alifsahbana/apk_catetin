 # DESIGN — CATETIN
**Design System & UI/UX Specification**  
**Versi:** 2.0  
**Status:** Konsep visual disepakati sebagai acuan perombakan  
**Arah desain:** Fresh Minimalist POS

---

## 1. Arah Visual

Catetin menggunakan pendekatan **Fresh Minimalist POS**: antarmuka aplikasi kasir/pencatatan pesanan yang modern, bersih, segar, dan mudah dioperasikan.

Karakter visual:
- Dominasi putih/off-white dengan hijau sebagai identitas.
- Oranye hanya sebagai aksen seperlunya.
- Kartu sederhana dengan border tipis dan bayangan sangat halus.
- Foto minuman asli sebagai visual utama menu jika aset tersedia.
- Ikon sederhana, tipografi tegas, dan hierarki informasi jelas.
- Tampilan terasa profesional dan ramah, bukan seperti aplikasi permainan atau marketplace.

**Prioritas desain:** kecepatan operasional dan keterbacaan lebih penting daripada dekorasi.

## 2. Referensi Visual Utama

Gunakan mockup UI Catetin yang telah disepakati dalam percakapan sebagai referensi arah visual:
- Splash/branding Catetin dengan elemen daun dan minuman.
- Halaman katalog menu.
- Bottom sheet kustomisasi.
- Halaman cek ulang/konfirmasi.
- Halaman antrean.
- Halaman riwayat penjualan.
- Halaman pengaturan.

Jika file gambar referensi belum ada di workspace, jangan mengklaim sudah membacanya. Minta pengguna menempatkan gambar ke `design/references/` atau gunakan spesifikasi tertulis dokumen ini. Jangan membuat layout baru yang menyimpang jauh tanpa alasan dan persetujuan.

## 3. Design Tokens

### 3.1 Warna

| Token | Hex | Penggunaan |
|---|---|---|
| Primary | `#16A34A` | Tombol utama, status aktif, identitas |
| Primary Dark | `#15803D` | Header/aksen hijau tua bila diperlukan |
| Accent | `#F97316` | Aksen, indikator jumlah, perhatian ringan |
| Background | `#F8FAFC` | Latar halaman |
| Surface | `#FFFFFF` | Kartu, bottom sheet, dialog |
| Text Primary | `#1E293B` | Teks utama |
| Text Secondary | `#64748B` | Teks pendukung |
| Border | `#E2E8F0` | Garis pembatas |
| Success Soft | `#DCFCE7` | Status sukses |
| No Sugar BG | `#FEE2E2` | Badge tanpa gula |
| No Sugar Text | `#DC2626` | Teks badge tanpa gula |
| Less BG | `#FEF3C7` | Badge sedikit gula/es |
| Less Text | `#D97706` | Teks badge sedikit gula/es |
| Normal BG | `#F1F5F9` | Badge pilihan normal |
| Normal Text | `#475569` | Teks pilihan normal |

Aturan:
- Jangan menggunakan semua warna secara bersamaan.
- Hijau digunakan untuk tindakan utama dan elemen aktif.
- Oranye digunakan sebagai aksen, bukan tombol utama kedua yang bersaing dengan hijau.
- Status khusus harus dibedakan dengan warna **dan teks**, tidak mengandalkan warna saja.
- Jaga kontras teks dan latar.

### 3.2 Tipografi

Gunakan font sistem/Roboto sebagai pilihan ringan dan offline. Font khusus seperti Plus Jakarta Sans boleh dipakai hanya jika file font dibundel secara lokal dan tidak menambah ketergantungan jaringan.

| Elemen | Ukuran panduan | Bobot |
|---|---:|---|
| Total harga/pendapatan | 24–28 sp | ExtraBold |
| Judul halaman | 20–22 sp | Bold |
| Judul kartu/nomor antrean | 18–20 sp | Bold |
| Nama menu | 15–16 sp | SemiBold |
| Isi dan detail | 14–16 sp | Regular |
| Badge/label | 12–14 sp | Bold/Medium |

### 3.3 Bentuk dan Spasi

- Area sentuh tombol utama minimal sekitar 48–56 dp.
- Radius kartu 14–18 dp.
- Radius tombol 12–14 dp; hindari semua komponen berbentuk kapsul.
- Gunakan spacing konsisten dengan basis 4/8 dp.
- Border tipis dan elevation rendah.
- Sisakan ruang cukup di bawah konten agar tidak tertutup bottom navigation atau bottom cart.

## 4. Navigasi Utama

Gunakan tiga tab bottom navigation:

1. **Catat** — ikon keranjang/tambah pesanan.
2. **Antrean** — ikon daftar/blender, dilengkapi badge jumlah pesanan aktif jika ada.
3. **Riwayat** — ikon struk/riwayat.

Pengaturan toko dan kelola menu diakses dari ikon pengaturan/menu di header halaman Catat atau melalui halaman pengaturan. Jangan menambah tab utama keempat tanpa alasan kuat.

## 5. Spesifikasi Layar

### 5.1 Splash / Branding

- Logo Catetin sederhana dengan elemen daun.
- Nama Catetin dan deskripsi singkat.
- Latar putih/off-white dengan aksen hijau.
- Jangan menambahkan animasi panjang atau aset besar.
- Splash tidak boleh menahan pengguna terlalu lama.

### 5.2 Halaman Catat Pesanan

Tujuan: memilih minuman dan memasukkannya ke keranjang secepat mungkin.

Susunan:
1. App bar dengan identitas Catetin dan akses kelola menu/pengaturan.
2. Sapaan atau informasi tanggal secukupnya; jangan memenuhi ruang.
3. Search field bila diperlukan.
4. Kategori menu opsional jika jumlah menu cukup banyak.
5. Grid dua kolom untuk kartu minuman.
6. Bottom cart bar yang muncul ketika keranjang berisi item.

Kartu menu:
- Foto minuman berbentuk crop konsisten jika aset tersedia.
- Nama minuman.
- Harga Rupiah.
- Tombol tambah yang jelas.
- Jangan memaksakan emoji sebagai visual utama jika foto tersedia.

Bottom cart bar:
- Jumlah total gelas.
- Total sementara.
- Tombol **Cek Ulang**.
- Tetap mudah dijangkau dan tidak menutupi menu.

State yang harus dirancang:
- Menu tersedia.
- Menu kosong/pertama kali.
- Pencarian tidak menemukan hasil.
- Keranjang kosong.
- Keranjang terisi.
- Gagal memuat data menu.

### 5.3 Bottom Sheet Kustomisasi Minuman

Dibuka ketika pengguna memilih kartu menu.

Isi:
- Foto kecil/nama/harga menu.
- Kontrol jumlah minus dan plus.
- Pilihan gula berbentuk ChoiceChip/segmented choice: Normal, Sedikit, Tanpa Gula.
- Pilihan es: Normal, Sedikit, Tanpa Es.
- Catatan opsional.
- Tombol **Tambahkan ke Pesanan**.

Perilaku:
- Default gula dan es adalah Normal.
- Pilihan aktif terlihat jelas.
- Kontrol jumlah mudah disentuh.
- Keyboard hanya muncul ketika pengguna mengetuk catatan.
- Jika pengguna menambah menu yang sama dengan opsi berbeda, jangan gabungkan secara keliru. Item dengan konfigurasi berbeda harus tetap dapat dibedakan.

### 5.4 Halaman Cek Ulang Pesanan

Ini adalah layar penting dan harus benar-benar dirancang sebagai tahap pemeriksaan sebelum antrean.

Isi:
- Header "Cek Ulang Pesanan".
- Pesan pengingat singkat: "Periksa kembali pesanan sebelum dibuat."
- Daftar item dengan nama, jumlah, harga satuan/subtotal, gula, es, dan catatan.
- Nama pelanggan opsional.
- Nomor antrean yang akan digunakan.
- Total pesanan ditampilkan menonjol.
- Tombol **Ubah Pesanan** dan **Pesanan Sudah Benar**.

Perilaku:
- Ubah Pesanan kembali ke katalog/keranjang tanpa menghilangkan data.
- Pesanan Sudah Benar membuka dialog konfirmasi akhir.
- Dialog berisi pertanyaan singkat dan aksi **Periksa Kembali** serta **Ya, Masukkan ke Antrean**.
- Setelah sukses, tampilkan feedback yang jelas dan arahkan pengguna ke tab Antrean atau berikan akses cepat ke antrean.

### 5.5 Halaman Antrean

Tujuan: menjadi panduan visual saat penjual membuat minuman.

Susunan kartu:
- Nomor antrean paling mudah terlihat.
- Nama pelanggan jika tersedia.
- Jam pesanan masuk.
- Daftar item, jumlah, dan instruksi.
- Badge permintaan khusus.
- Checklist per item untuk membantu proses pembuatan.
- Total harga.
- Tombol lebar **Selesai & Serahkan**.

Badge:
- Tanpa Gula: merah muda/merah dengan teks jelas.
- Sedikit Gula atau Sedikit Es: kuning/oranye.
- Normal: abu-abu netral.
- Tanpa Es: gunakan label yang mudah dibedakan; jangan mengandalkan warna saja.

State:
- Antrean kosong dengan ikon/ilustrasi sederhana dan teks ramah.
- Antrean terisi.
- Banyak pesanan dengan scroll yang nyaman.
- Dialog konfirmasi saat menyelesaikan pesanan.
- Feedback saat pesanan berhasil dipindah ke riwayat.

### 5.6 Halaman Riwayat & Hasil Penjualan

Susunan:
1. Header "Riwayat & Hasil".
2. Kartu ringkasan pendapatan.
3. Dua metrik pendukung: jumlah pesanan selesai dan total gelas.
4. Filter Hari Ini, Kemarin, Semua.
5. Daftar transaksi.

Kartu ringkasan:
- Boleh memakai hijau solid atau gradasi hijau sangat halus.
- Angka pendapatan menjadi fokus.
- Jangan memakai grafik kompleks pada versi awal.

Kartu transaksi:
- Nomor antrean/nama.
- Waktu selesai.
- Ringkasan item.
- Total harga.
- Dapat diketuk untuk membuka detail.

State:
- Riwayat kosong.
- Riwayat tersedia.
- Filter tanpa hasil.
- Error memuat data.

### 5.7 Detail Riwayat

- Menampilkan informasi transaksi secara lengkap.
- Menampilkan waktu pesanan dan waktu selesai.
- Menampilkan snapshot nama/harga item, jumlah, gula, es, catatan.
- Aksi hapus jika fitur diaktifkan harus disertai dialog konfirmasi.

### 5.8 Kelola Menu

- Daftar menu aktif dan nonaktif.
- Aksi tambah dan edit.
- Form nama, harga, dan gambar/ikon.
- Validasi input jelas.
- Nonaktifkan menu lebih disarankan daripada menghapus permanen jika menu pernah dipakai dalam transaksi.

### 5.9 Pengaturan

Sederhana dan tidak menjadi fokus utama:
- Informasi toko bila dibutuhkan.
- Kelola menu.
- Preferensi sederhana.
- Tentang aplikasi.

Jangan membuat halaman pengaturan besar yang tidak dibutuhkan versi awal.

## 6. Komponen yang Dapat Digunakan Ulang

- `PrimaryButton`
- `SecondaryButton`
- `MenuProductCard`
- `CartSummaryBar`
- `OptionChip`
- `SpecialRequestBadge`
- `OrderItemTile`
- `OrderQueueCard`
- `SalesSummaryCard`
- `TransactionHistoryCard`
- `EmptyState`
- `ConfirmActionDialog`
- `PriceText`

Komponen dibuat konsisten dan tidak perlu dibuat terlalu abstrak. Hindari duplikasi tampilan yang menyebabkan gaya antarhalaman berbeda.

## 7. Interaksi dan Microcopy

Gunakan bahasa Indonesia yang singkat dan jelas.

Contoh:
- "Tambahkan ke Pesanan"
- "Cek Ulang"
- "Ubah Pesanan"
- "Pesanan Sudah Benar"
- "Ya, Masukkan ke Antrean"
- "Periksa Kembali"
- "Selesai & Serahkan"
- "Belum ada pesanan dalam antrean"
- "Pesanan berhasil dimasukkan ke antrean"

Konfirmasi hanya untuk tindakan yang berdampak penting, seperti memasukkan pesanan dan menyelesaikan/menyerahkan pesanan. Hindari dialog berulang yang tidak memberi nilai.

## 8. Responsivitas dan Aksesibilitas

- Prioritaskan ukuran ponsel Android umum.
- Gunakan layout adaptif agar tidak overflow pada layar kecil.
- Hormati system insets dan keyboard.
- Pastikan teks penting tidak terpotong.
- Area sentuh cukup besar dan memiliki jarak.
- Status penting disampaikan melalui label teks selain warna.
- Scroll harus tetap nyaman saat daftar panjang.
- Jangan menempatkan tombol utama terlalu dekat dengan system navigation.

## 9. Prinsip Implementasi UI

- Gunakan Material 3 dengan tema Catetin.
- Gunakan widget Flutter standar bila sudah mencukupi.
- Hindari blur/glassmorphism berat, animasi berlebihan, dan gradient di setiap kartu.
- Optimalkan ukuran foto minuman; sediakan placeholder dan error fallback.
- Jangan mengambil foto/font dari internet saat aplikasi berjalan sebagai ketergantungan inti.
- Hindari satu widget raksasa untuk seluruh layar.
- Gunakan `const` dan pola rebuild yang efisien.
- Semua tombol harus memiliki fungsi nyata.
- Semua state penting (kosong, loading, error, berhasil) harus ditangani.

---

**Akhir Design Catetin.** Dokumen ini menjadi acuan visual, tata letak, dan perilaku UI/UX.

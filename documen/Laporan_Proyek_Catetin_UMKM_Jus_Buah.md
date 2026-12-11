**LAPORAN PROYEK**

**RANCANGAN DAN PROTOTYPE SISTEM INFORMASI BISNIS DIGITAL**

**Catetin: Aplikasi Pencatatan Pesanan Digital**

untuk UMKM Jus Buah (Foodcolony, Pamekasan)

| **Mata** **kuliah** | Kewirausahaan dan Bisnis SI (MKB020215, 3 SKS) |
| --- | --- |
| **Dosen** **pengampu** | Sitti Mukamilah, M.Pd |
| **Kelompok** | Kelompok 6 |
| **Anggota** | Moh. Alif Sahbana (20241230022)  <br>Moh. Ma’mon (20241230014)  <br>Roni Ariansyah (20241230023) |
| **Mitra (UMKM/****pesantren****)** | UMKM Jus Buah, Foodcolony, Jl. Kesehatan, RW 05, Barurambat Kota, Kecamatan Pamekasan, Kabupaten Pamekasan |
| **Tanggal** **pengumpulan** | 1 Desember 2026 |

**Program Studi S1** **Sistem** **Informasi**

Fakultas Teknik, Universitas Islam Madura

2026

# 1. Gambaran Umum

## 1.1 Profil Mitra dan Masalah

**Tabel 1.** Profil mitra dan masalah yang diselesaikan

| **Unsur** | **Isian** |
| --- | --- |
| Nama mitra dan lokasi | UMKM Jus Buah, Foodcolony, Jl. Kesehatan, RW 05, Barurambat Kota, Kecamatan Pamekasan, Kabupaten Pamekasan. Observasi dan wawancara dilakukan pada 18 Oktober 2026. |
| Jenis usaha dan produk/layanan | Usaha minuman jus dan buah; penjualan dilakukan melalui toko fisik (offline). Usaha telah berjalan sekitar 2 tahun dan dikelola langsung oleh pemilik tanpa pekerja. |
| Pelanggan utama | Pelajar, mahasiswa, dan masyarakat sekitar yang lalu-lalang di area Foodcolony. Hasil wawancara juga mencatat adanya pelanggan yang menyukai jus tanpa gula. |
| Masalah utama (dari observasi) | (1) Pesanan pelanggan tidak dicatat sehingga berisiko tertukar atau terlupa. (2) Stok buah yang mudah busuk sulit diperkirakan. (3) Penjualan masih bergantung pada pembeli yang datang langsung sehingga jangkauan pasar terbatas. |
| Peluang terpilih | Pencatatan pesanan digital dipilih karena langsung menjawab masalah pesanan yang tidak terdokumentasi, dapat dioperasikan melalui HP, relatif sederhana dan terjangkau, serta memungkinkan pencatatan permintaan khusus pelanggan. |

## 1.2 Ringkasan Sistem Informasi

**Tabel 2.** Ringkasan sistem informasi yang dibuat

| **Unsur** | **Isian** |
| --- | --- |
| Nama sistem | Catetin: Aplikasi Pencatatan Pesanan Digital untuk UMKM Jus Buah. |
| Jenis sistem | Aplikasi mobile untuk pencatatan dan pengelolaan pesanan minuman; mencakup katalog menu, keranjang, cek ulang, antrean pembuatan, riwayat, dan ringkasan penjualan. Bukan sistem inventori atau akuntansi kompleks. |
| Pengguna utama | Pemilik/penjaga UMKM Jus Buah sebagai operator aplikasi. Pelanggan menyampaikan pesanan dan membantu memeriksa ulang detail, tetapi tidak mengoperasikan aplikasi. |
| Tujuan sistem | Membantu pemilik mencatat pesanan secara terstruktur, mengurangi risiko kesalahan melalui cek ulang dan instruksi khusus yang jelas, serta memudahkan pengelolaan antrean dan peninjauan riwayat pesanan selesai. |
| Platform dan teknologi | Target awal Android menggunakan Flutter 3.47.6 dan Dart 3.13.5, Provider, serta SQLite lokal melalui sqflite. Preview Web tersedia dengan penyimpanan in-memory sehingga bukan penyimpanan permanen seperti Android. |
| Status saat ini | Prototype berjalan sebagian; progres sekitar 80% berdasarkan keterangan kelompok. Status penyelesaian setiap fitur dan kesiapan operasional perlu dikonfirmasi melalui pengujian langsung. |

# 2. Keterkaitan dengan Model Bisnis (BMC)

**Tabel 3.** BMC ringkas dan dukungan sistem informasi

| **Blok BMC** | **Isi singkat BMC** | **Dukungan sistem informasi** |
| --- | --- | --- |
| Customer Segments | Pemilik UMKM Jus Buah sebagai pengguna aplikasi; pembeli yang dilayani meliputi pelajar, mahasiswa, dan masyarakat sekitar. | Antarmuka Catat, Antrean, dan Riwayat ditujukan bagi pemilik. Detail pesanan yang tercatat membantu pemilik melayani pembeli secara lebih tepat. |
| Value Propositions | Pesanan tercatat rapi, termasuk varian, jumlah, dan permintaan khusus; dapat diperiksa ulang sebelum dibuat; praktis digunakan melalui HP. | Katalog, kustomisasi gula/es/catatan, keranjang, cek ulang, konfirmasi, antrean FIFO, dan riwayat menyediakan nilai utama tersebut. |
| Channels | Catetin digunakan melalui HP pemilik. WhatsApp dan Instagram menjadi kanal komunikasi/promosi usaha; pendampingan awal dilakukan langsung di lokasi. | Aplikasi menjadi alat operasional internal. WhatsApp/Instagram tetap menjadi kanal komunikasi atau promosi usaha, bukan integrasi otomatis dalam versi awal. |
| Customer Relationships | Pendampingan awal, bantuan melalui WhatsApp, dan perlindungan data pelanggan. | Alur aplikasi dibuat sederhana agar pemilik mudah menggunakannya. Nama pelanggan bersifat opsional; data tidak digunakan untuk promosi tanpa izin. |
| Revenue Streams | Versi dasar gratis; rencana langganan bulanan terjangkau serta biaya pelatihan/pemasangan awal masih berupa asumsi dalam BMC. | Versi Catetin yang dibuat saat ini berfungsi sebagai solusi operasional mitra. Model biaya/pendapatan layanan lanjutan belum divalidasi dan tidak menjadi fitur transaksi aplikasi. |
| Key Resources | HP dan internet; rancangan awal Google Sheets/Forms; tim pengembang tiga orang; data pesanan. | Rancangan awal telah berkembang menjadi aplikasi Flutter, Dart, Provider, SQLite lokal, serta aset gambar menu dan perangkat Android. |
| Key Activities | Merancang sistem pencatatan, melatih pemilik, uji coba dan evaluasi, serta promosi melalui media sosial. | Aplikasi mendukung pencatatan, pemeriksaan pesanan, antrean, penyelesaian, riwayat, dan ringkasan. Pelatihan, uji coba, serta promosi tetap dilakukan di luar aplikasi. |
| Key Partnerships | UMKM Jus Buah sebagai mitra uji coba; pemasok buah; penyedia teknologi; kampus. | Pemilik menjadi mitra utama untuk validasi. Penyedia teknologi menyediakan framework dan paket pengembangan; pemasok buah belum terintegrasi karena inventori tidak termasuk ruang lingkup versi awal. |
| Cost Structure | Kuota internet dan transportasi, waktu tim, promosi digital, serta hosting/domain jika kelak sistem dikembangkan secara online. | Versi Android menggunakan penyimpanan lokal sehingga tidak memerlukan server/hosting untuk alur inti. Biaya perangkat, internet, transportasi, pengembangan, dan perawatan perlu dicatat berdasarkan pengeluaran aktual. |

Peran sistem informasi dalam model bisnis Catetin adalah mengelola proses pesanan dari pencatatan hingga penyerahan melalui alur yang terstruktur. Sistem mengolah data menu, jumlah, pilihan gula dan es, catatan khusus, waktu pemesanan, serta status penyelesaian. Data tersebut disimpan secara lokal dan ditampilkan kembali dalam antrean, riwayat, serta ringkasan penjualan. Dengan demikian, pemilik dapat memeriksa pesanan sebelum dibuat dan meninjau pesanan yang telah diselesaikan. Integrasi dengan stok, pembayaran digital, dan kanal promosi belum termasuk dalam versi awal.

# 3. Analisis Kebutuhan

## 3.1 Proses Bisnis Saat Ini dan Usulan

| ![image1.png](laporan_images/image1.png) |
| --- |

*Sumber: ringkasan alur pada Laporan BMC Catetin (Kelompok 6, 2026).*

**Gambar 1.** *Proses* *bisnis* *saat* *ini*

| ![image2.png](laporan_images/image2.png) |
| --- |

*Sumber: disusun berdasarkan PRD Catetin versi 2.0.*

**Gambar 2.** *Proses* *bisnis* *usulan* *dengan* *sistem* *informasi*

**Tabel 4.** Masalah pada proses saat ini dan perbaikannya melalui sistem

| **No** | **Masalah pada proses saat ini** | **Perbaikan melalui sistem** |
| --- | --- | --- |
| 1 | Pesanan pelanggan tidak dicatat; pemilik mengandalkan ingatan ketika menerima dan menyiapkan pesanan. | Setiap pesanan dimasukkan ke aplikasi dan disimpan setelah konfirmasi; detail transaksi dapat dilihat kembali pada antrean dan riwayat. |
| 2 | Permintaan khusus pelanggan, misalnya jus tanpa gula, berisiko terlupa atau tertukar saat proses pembuatan. | Setiap item menyediakan pilihan gula, es, jumlah, dan catatan. Instruksi khusus ditampilkan menonjol pada kartu antrean. |
| 3 | Sebelum dibuat, detail pesanan tidak memiliki tahap pemeriksaan digital dan antrean terstruktur. | Halaman Cek Ulang menampilkan seluruh item dan total; setelah disetujui, pesanan masuk antrean FIFO dan dapat ditandai selesai setelah diserahkan. |

## 3.2 Pengguna dan Peran

**Tabel 5.** Aktor pengguna sistem

| **Aktor** | **Peran** | **Kebutuhan utama** |
| --- | --- | --- |
| Pemilik UMKM / operator | Pengguna langsung yang mengelola menu, mencatat pesanan, memeriksa antrean, menyelesaikan pesanan, dan melihat riwayat. | Alur cepat, minim pengetikan, instruksi mudah dibaca, data tersimpan, dan dapat digunakan tanpa internet. |
| Pelanggan | Menyampaikan pesanan dan membantu pemilik memeriksa detail pesanan; bukan pengguna langsung aplikasi. | Pesanan, jumlah, pilihan gula/es, dan permintaan khusus dipahami serta dikonfirmasi dengan benar. |
| Tim pengembang | Menyiapkan, memperbaiki, menguji, dan memelihara aplikasi; bukan operator harian UMKM. | Spesifikasi kebutuhan jelas, struktur kode terpisah, serta skenario pengujian dan dokumentasi teknis. |

## 3.3 Kebutuhan Fungsional

**Tabel 6.** Daftar kebutuhan fungsional

| **ID** | **Kebutuhan fungsional (sistem harus dapat...)** | **Aktor** | **Prioritas** | **Masalah terkait** |
| --- | --- | --- | --- | --- |
| KF-01 | Menampilkan katalog menu serta memungkinkan pemilik menambah, mengubah, dan menonaktifkan menu. | Pemilik | Wajib | 1 |
| KF-02 | Membuat pesanan berisi satu atau beberapa item dengan jumlah, pilihan gula, pilihan es, dan catatan tambahan. | Pemilik | Wajib | 1, 2 |
| KF-03 | Menampilkan keranjang dan halaman cek ulang, memungkinkan perubahan sebelum konfirmasi, serta menyimpan pesanan hanya setelah persetujuan. | Pemilik | Wajib | 1, 3 |
| KF-04 | Menampilkan pesanan aktif sesuai urutan FIFO, memperjelas instruksi khusus, menyediakan checklist item, dan memindahkan pesanan ke status selesai setelah diserahkan. | Pemilik | Wajib | 2, 3 |
| KF-05 | Menyimpan riwayat pesanan selesai serta menampilkan ringkasan pendapatan, jumlah pesanan, dan jumlah gelas; filter periode dan detail transaksi menjadi pengembangan lanjutan. | Pemilik | Wajib (riwayat & ringkasan); Penting (filter/detail) | 1, 3 |

Keterangan prioritas: Wajib = kebutuhan inti; Penting = kebutuhan lanjutan. ID masalah merujuk pada Tabel 4.

## 3.4 Kebutuhan Non-Fungsional

**Tabel 7.** Kebutuhan non-fungsional

| **Aspek** | **Kebutuhan** |
| --- | --- |
| Kemudahan penggunaan | Antarmuka Bahasa Indonesia, pilihan visual, minim pengetikan, kontrol mudah disentuh, serta informasi penting mudah dipindai ketika toko ramai. |
| Keamanan dan privasi data | Data transaksi disimpan lokal pada perangkat Android. Nama pelanggan opsional; tidak ada akun atau multi-user pada versi awal. Perangkat perlu dijaga oleh pemilik dan data pelanggan tidak digunakan untuk promosi tanpa izin. |
| Ketersediaan dan kinerja | Fitur inti harus dapat berjalan tanpa internet. Navigasi dan penyimpanan diharapkan responsif; data harus tetap tersedia setelah aplikasi ditutup dan dibuka kembali. Kinerja aktual perlu diuji pada perangkat Android sasaran. |
| Biaya dan perawatan | Memanfaatkan Flutter dan paket yang digunakan pada proyek; penyimpanan lokal menghindari kebutuhan server untuk fitur inti. Biaya internet, perangkat, transportasi, dan perawatan dicatat berdasarkan penggunaan nyata. |
| Kompatibilitas perangkat | Target operasional awal adalah ponsel Android. Preview Web dapat dijalankan melalui Chrome, tetapi menggunakan penyimpanan in-memory dan tidak menggantikan penyimpanan permanen Android. |

# 4. Rancangan Sistem Informasi

## 4.1 Arsitektur Sistem

| ![image3.png](laporan_images/image3.png) |
| --- |

*Sumber: disusun berdasarkan Tech Stack Aplikasi Catetin dan PRD versi 2.0.*

**Gambar 3.** *Arsitektur* *sistem* *informasi*

**Tabel 8.** Komponen arsitektur

| **Komponen** | **Penjelasan** |
| --- | --- |
| Pengguna dan perangkat | Pemilik UMKM mengoperasikan aplikasi melalui perangkat Android. Pelanggan menyampaikan pesanan kepada pemilik dan tidak masuk langsung ke aplikasi. |
| Antarmuka/aplikasi | Aplikasi Catetin dibangun dengan Flutter dan Material Design 3. Halaman utama meliputi Catat Pesanan, Antrean, Riwayat, Kelola Menu, Pengaturan, Cek Ulang, dan Detail Transaksi. |
| Basis data/penyimpanan | Android menggunakan SQLite lokal melalui package sqflite dengan database catetin.db dan tabel menus, orders, serta order_items. Pada target Web, repository memakai penyimpanan in-memory untuk preview. |
| Layanan eksternal | Tidak ada layanan eksternal yang menjadi ketergantungan alur inti. Aplikasi tidak menggunakan payment gateway, kurir, marketplace, atau sinkronisasi cloud pada versi awal. |
| Keamanan dan hak akses | Pendekatan single-device dan offline-first tanpa login/multi-user. Data berada di perangkat; pemilik perlu menjaga perangkat dan membatasi akses fisik. Detail kontrol keamanan perangkat perlu mengikuti konfigurasi Android yang digunakan. |

## 4.2 Modul dan Fitur

**Tabel 9.** Modul sistem dan statusnya

| **Modul** | **Fitur utama** | **Kebutuhan terkait** | **Status** |
| --- | --- | --- | --- |
| Katalog & kelola menu | Menampilkan menu, pencarian bila diperlukan, tambah/edit/nonaktifkan menu. | KF-01 | Sebagian* |
| Pencatatan & konfirmasi | Pilih menu, atur jumlah/gula/es/catatan, keranjang, cek ulang, dan konfirmasi. | KF-02, KF-03 | Sebagian* |
| Antrean & penyelesaian | Antrean FIFO, instruksi khusus, checklist item, dan aksi Selesai & Serahkan. | KF-04 | Sebagian* |
| Riwayat & ringkasan | Riwayat transaksi selesai serta pendapatan, jumlah pesanan, dan total gelas. | KF-05 | Sebagian* |

**Status “Sebagian” merupakan penandaan sementara berdasarkan keterangan progres keseluruhan sekitar 80%; ubah per modul setelah pemeriksaan fitur dan pengujian aktual.*

## 4.3 Alur Sistem

| ![image4.png](laporan_images/image4.png) |
| --- |

*Sumber: disusun berdasarkan kebutuhan fungsional pada PRD Catetin versi 2.0.*

**Gambar 4. Diagram konteks / DFD Level 0 sistem Catetin**

## 4.4 Rancangan Basis Data

| ![image5.png](laporan_images/image5.png) |
| --- |

*Catatan: rancangan logis; cocokkan kolom dan relasi dengan database aktual sebelum finalisasi.*

**Gambar 5.** *Rancangan* *basis data (ERD)*

**Tabel 10.** Entitas atau tabel data utama

| **Entitas/tabel** | **Atribut utama (rancangan logis)** | **Keterangan** |
| --- | --- | --- |
| menu | id; name; price; image/icon; is_active | Menyimpan daftar menu yang dapat dipilih. Nama, harga, dan status aktif diperlukan untuk pengelolaan menu. |
| orders | id; queue_number; customer_name (opsional); total_amount; status; created_at; completed_at | Menyimpan data pesanan dan status. Nomor antrean dibuat per hari; waktu selesai menjadi dasar ringkasan penjualan. |
| order_items | id; order_id; menu_name_snapshot; unit_price_snapshot; quantity; sugar_level; ice_level; notes; checklist | Menyimpan rincian item pesanan. Snapshot nama dan harga menjaga transaksi lama tidak berubah saat data menu diedit. |

## 4.5 Rancangan Antarmuka

| ![image6.png](laporan_images/image6.png) | ![image7.png](laporan_images/image7.png) | ![image8.png](laporan_images/image8.png) |
| --- | --- | --- |

**Gambar 6.** *Rancangan* *antarmuka* *layar* *utama*

# 5. Prototype/Sistem yang Dibuat

## 5.1 Teknologi dan Tautan

**Tabel 11.** Alat dan teknologi yang dipakai

| **Komponen** | **Yang dipakai** | **Alasan memilih** |
| --- | --- | --- |
| Desain antarmuka | Flutter Material Design 3; arah visual Fresh Minimalist POS sesuai dokumen Design Catetin. | Mendukung tampilan mobile yang konsisten, bersih, responsif, dan mudah dibaca. |
| Pengembangan | Flutter SDK 3.47.6 (stable), Dart 3.13.5, Provider ^6.1.2. | Satu basis kode untuk Android dan preview Web; Provider mengelola state menu, keranjang, dan pesanan. |
| Penyimpanan data | sqflite ^2.3.3+1, SQLite lokal pada Android; tabel menus, orders, order_items. sqflite_common_ffi dan adaptor Web untuk lingkungan pengujian/preview. | Mendukung pendekatan offline-first dan penyimpanan lokal. Preview Web memakai in-memory storage sehingga data tidak diperlakukan sebagai penyimpanan permanen. |
| Penerapan/hosting | Target utama berupa aplikasi Android (APK/AAB). Build menggunakan Android SDK, JDK 17, dan Gradle Kotlin DSL. Preview Web dijalankan lokal melalui Flutter Web/Chrome. | Fitur inti berjalan lokal sehingga tidak memerlukan server hosting. Tautan web publik belum dicantumkan dalam dokumen teknis. |

## 5.2 Tangkapan Layar

| ![image9.png](laporan_images/image9.png) | ![image10.png](laporan_images/image10.png) |
| --- | --- |

**Gambar 7.** *Tangkapan* *layar* *prototype (data dummy* *atau* *disamarkan**)*

## 5.3 Pengujian Fungsional

**Tabel 12.** Skenario uji fungsi utama

| **ID** | **Skenario uji** | **Langkah singkat** | **Hasil diharapkan** | **Hasil aktual** | **Status** |
| --- | --- | --- | --- | --- | --- |
| UJ-01 | Kelola menu | Tambah satu menu, ubah nama/harga, lalu nonaktifkan menu. | Menu tersimpan; perubahan tampil; menu nonaktif tidak muncul pada katalog pemesanan; transaksi lama tidak berubah. | Menu berhasil ditambahkan, diubah, dan dinonaktifkan | Berhasil |
| UJ-02 | Mencatat dan mengkustomisasi item | Pilih beberapa minuman; ubah jumlah, gula, es, dan catatan; masukkan ke keranjang. | Setiap item menampilkan konfigurasi yang benar dan subtotal/total dihitung sesuai jumlah × harga. | Pesanan berhasil dicatat dengan jumlah, pilihan gula, es, dan catatan sesuai input | Berhasil |
| UJ-03 | Cek ulang dan konfirmasi | Buka cek ulang; ubah pesanan; lakukan konfirmasi akhir. | Isi keranjang tetap ada saat kembali mengubah; pesanan belum masuk antrean sebelum konfirmasi; setelah disetujui pesanan tersimpan. | Pesanan berhasil diperiksa dan dimasukkan ke antrean setelah konfirmasi. | Berhasil |
| UJ-04 | Antrean dan penyelesaian | Buat dua pesanan; lihat urutan antrean; periksa instruksi; selesaikan satu pesanan. | Antrean tampil FIFO; instruksi khusus terlihat; checklist tidak otomatis mengubah status; pesanan berpindah setelah aksi Selesai & Serahkan. | Antrean tampil berurutan dan pesanan berhasil dipindahkan ke riwayat. | Berhasil |
| UJ-05 | Riwayat dan ringkasan | Selesaikan pesanan; buka riwayat dan ringkasan; tutup dan buka kembali aplikasi. | Pesanan tampil di riwayat; pendapatan/jumlah pesanan/jumlah gelas sesuai transaksi selesai; data tetap tersedia setelah aplikasi dibuka kembali. | Riwayat dan ringkasan penjualan berhasil menampilkan data transaksi yang selesai. | Berhasil |

Ringkasan uji: lima skenario uji utama pada Tabel 12 telah dijalankan melalui Web Preview pada browser Google Chrome di laptop, dengan hasil 5 dari 5 skenario berhasil (100%). Pengujian input kosong/tidak valid juga berjalan lancar tanpa kendala. Temuan yang tersisa hanya berupa penyesuaian minor pada tampilan yang akan diperbaiki. Karena Web Preview memakai penyimpanan in-memory, pengujian persistensi data SQLite (catetin.db) pada perangkat Android fisik (APK) masih menjadi tindak lanjut. Keterbatasan versi awal meliputi belum adanya login, multi-user, sinkronisasi cloud, inventori, pembayaran digital, serta integrasi promosi.

# 6. Validasi dengan Mitra dan Calon Pengguna

**Tabel 13.** Responden atau mitra validasi

| **No** | **Peran responden** | **Metode (wawancara/survei/uji coba)** | **Tanggal** | **Dokumentasi** |
| --- | --- | --- | --- | --- |
| 1 | Pemilik UMKM Jus Buah (mitra utama) | Uji coba dan wawancara singkat — telah dilakukan; pemilik senang dan menyetujui alur serta tampilan aplikasi. | 20 Desember 2026 | [Tempel foto/lembar persetujuan/catatan] |
| 2 | Calon pengguna/pelaku UMKM 1 | Uji coba alur pencatatan — tidak dilakukan karena pengguna aplikasi hanya pemilik UMKM. | - | [Lampirkan bukti] |
| 3 | Calon pengguna/pelaku UMKM 2 | Uji coba alur cek ulang dan antrean — tidak dilakukan karena pengguna aplikasi hanya pemilik UMKM. | - | [Lampirkan bukti] |
| 4 | Calon pengguna/pelaku UMKM 3 | Uji coba alur riwayat dan ringkasan — tidak dilakukan karena pengguna aplikasi hanya pemilik UMKM. | - | [Lampirkan bukti] |
| 5 | Calon pengguna/pelaku UMKM 4 | Wawancara/survei kemudahan dan manfaat — tidak dilakukan karena pengguna aplikasi hanya pemilik UMKM. | - | [Lampirkan bukti] |

**Tabel 14.** Siklus build–measure–learn

| **Siklus** | **Build (apa yang dibuat/diuji)** | **Measure (apa yang diukur dan hasilnya)** | **Learn (temuan dan perubahan)** |
| --- | --- | --- | --- |
| 1 | Prototype alur inti: katalog, kustomisasi, keranjang, cek ulang, konfirmasi, dan antrean. | Ukur keberhasilan tugas, waktu pencatatan, kesalahan input, serta pemahaman pemilik. Hasil: seluruh tugas alur inti berhasil dijalankan tanpa kesalahan input, dan pemilik memahami alur pencatatan. | Temuan dan masukan mitra: pemilik senang dan menyetujui alur aplikasi tanpa permintaan perubahan. Perubahan yang diterapkan: tidak ada perubahan berdasarkan masukan mitra. |
| 2 | Perbaikan prototype berdasarkan hasil uji; fokus pada keterbacaan instruksi, antrean, penyelesaian, dan riwayat. | Ukur kemudahan penggunaan ulang, ketepatan status, dan kesesuaian ringkasan transaksi. Hasil: status antrean, penyelesaian pesanan, dan ringkasan transaksi tampil sesuai (5 dari 5 skenario uji berhasil). | Temuan lanjutan dan perubahan: penyesuaian minor pada tampilan akan diperbaiki. Fitur yang belum dapat dipenuhi: uji persistensi SQLite pada perangkat Android (APK). |

Kesesuaian dengan kebutuhan mitra: dari sisi rancangan, Catetin menjawab kebutuhan pencatatan dan pemeriksaan ulang pesanan melalui katalog, pilihan gula/es, catatan, konfirmasi, dan antrean. Hasil validasi langsung pada 20 Desember 2026 menunjukkan pemilik senang dan menyetujui aplikasi. Validasi hanya dilakukan kepada pemilik karena aplikasi digunakan oleh pemilik UMKM sebagai operator tunggal pencatatan pesanan. Hambatan model bisnis: rencana langganan dan biaya pelatihan/pemasangan pada BMC masih berupa asumsi; kebutuhan inventori, pembayaran digital, dan integrasi promosi berada di luar ruang lingkup versi awal.

# 7. Strategi Pemasaran Digital Sederhana

**Tabel 15.** Rencana pemasaran digital

| **Unsur** | **Rencana** |
| --- | --- |
| Target pasar (dari BMC) | Pelanggan UMKM Jus Buah, terutama pelajar, mahasiswa, dan masyarakat sekitar Foodcolony, Pamekasan. Sasaran komunikasi digital adalah calon pembeli lokal; pengguna aplikasi Catetin tetap pemilik usaha. |
| Pesan utama (proposisi nilai) | Jus buah dengan pilihan sesuai permintaan pelanggan, termasuk pilihan tanpa gula. Informasi menu, harga, dan ketersediaan harus disampaikan secara benar; hindari klaim kesehatan yang tidak memiliki bukti. |
| Kanal digital dan alasannya | Saat ini usaha belum menggunakan WhatsApp maupun media sosial lainnya; penjualan dan komunikasi pelanggan masih berfokus sepenuhnya pada toko/gerobak fisik (offline). Tidak ada integrasi kanal digital dengan Catetin pada versi awal. |
| Konten dan jadwal | Rencana: unggah daftar menu/harga dan foto produk secara berkala (misalnya 2–3 kali per minggu), serta informasi jam/ketersediaan ketika ada perubahan. Frekuensi final disesuaikan kemampuan pemilik. |
| Penawaran/promosi | Promosi sederhana seperti paket menu atau potongan harga hanya jika benar-benar berlaku dan disetujui pemilik. Jangan menjanjikan manfaat kesehatan atau stok yang tidak dapat dipastikan. Minta izin sebelum mengirim pesan promosi langsung. |
| Indikator keberhasilan | Catat jumlah pertanyaan masuk, respons pelanggan, pesanan yang berasal dari kanal digital, jangkauan/interaksi unggahan, dan pembelian ulang. Baseline serta target angka: belum ditetapkan, karena saat ini usaha masih berfokus pada penjualan offline di toko/gerobak. |
| Peran sistem dalam pemasaran | Catetin bukan alat promosi dan tidak terhubung otomatis dengan WhatsApp/Instagram. Riwayat pesanan dan ringkasan penjualan dapat membantu pemilik meninjau menu yang sering dipesan untuk bahan evaluasi promosi. |

# 8. Rencana Operasional dan Estimasi Biaya Dasar

## 8.1 Rencana Operasional

**Tabel 16.** Kegiatan operasional dengan dukungan sistem

| **Kegiatan** | **Penanggung jawab** | **Frekuensi/jadwal** | **Dukungan sistem** |
| --- | --- | --- | --- |
| Memperbarui menu dan harga | Pemilik UMKM | Saat ada perubahan menu/harga | Kelola Menu untuk tambah, ubah, atau menonaktifkan menu. |
| Mencatat, memeriksa, dan mengonfirmasi pesanan | Pemilik UMKM | Setiap pesanan masuk | Katalog, kustomisasi, keranjang, cek ulang, dan konfirmasi pesanan. |
| Membuat, menyerahkan, dan merekap pesanan | Pemilik UMKM | Setiap pesanan; rekap harian/mingguan | Antrean FIFO, instruksi item, aksi selesai, riwayat, dan ringkasan penjualan. |

## 8.2 Estimasi Biaya

**Tabel 17.** Estimasi biaya pengembangan dan operasional

| **Komponen biaya** | **Jenis** | **Estimasi (Rp)** | **Keterangan** |
| --- | --- | --- | --- |
| Lisensi framework dan paket utama (Flutter, Dart, Provider, SQLite/sqflite) | Sekali / penggunaan proyek | Rp 0* | Tidak ada biaya lisensi berbayar yang dicantumkan dalam Tech Stack. Pastikan kembali bila memakai layanan/aset berbayar. |
| Kuota internet dan transportasi pengembangan/validasi | Per kegiatan / bulanan | Rp 50.000 | Estimasi pengeluaran kelompok selama pengembangan, kunjungan, dan pengujian. |
| Perangkat, pemeliharaan, dan kebutuhan operasional lain | Sekali / bulanan | Rp 0 | Menggunakan perangkat pribadi yang sudah dimiliki (kontribusi/in-kind). |
| Total estimasi |  | Rp 50.000 | Total estimasi biaya pengembangan dan validasi. |

## 8.3 Estimasi Pendapatan dan Titik Impas Sederhana

Asumsi: BMC Catetin merencanakan versi dasar gratis, kemungkinan langganan bulanan, serta biaya pelatihan/pemasangan awal; seluruhnya masih asumsi dan belum dikonfirmasi. Harga layanan, jumlah pengguna berbayar, biaya operasional, serta omzet UMKM belum tersedia. Pendapatan per bulan: belum ada pendapatan karena versi dasar diberikan gratis kepada mitra. Titik impas: belum dapat dihitung karena belum ada pendapatan. Nilai tidak diisi dengan angka perkiraan yang belum terverifikasi.

# 9. Kesimpulan dan Tindak Lanjut

## 9.1 Kesimpulan

Catetin merupakan aplikasi mobile pencatatan pesanan untuk menjawab masalah pesanan UMKM Jus Buah yang sebelumnya tidak dicatat terstruktur. Fitur yang dirancang meliputi katalog, kustomisasi, cek ulang, konfirmasi, antrean FIFO, penyelesaian, riwayat, dan ringkasan penjualan. Aplikasi menargetkan Android dengan Flutter dan SQLite lokal agar alur inti dapat berjalan tanpa internet. Progres prototype sekitar 80% berdasarkan keterangan kelompok; uji fungsional pada Web Preview menunjukkan 5 dari 5 skenario berhasil, dan validasi kepada pemilik UMKM pada 20 Desember 2026 mendapat tanggapan senang dan setuju.

Keterbatasan: versi awal belum mencakup login, multi-user, sinkronisasi cloud, manajemen stok, pembayaran digital, akuntansi, dan integrasi promosi. Preview Web memakai penyimpanan in-memory, bukan penyimpanan permanen Android. Validasi baru dilakukan kepada pemilik UMKM sebagai pengguna tunggal. Tindak lanjut: selesaikan serta uji fitur inti dan persistensi SQLite pada Android, perbaiki penyesuaian minor tampilan, dan pertimbangkan fitur lanjutan hanya setelah kebutuhan mitra dikonfirmasi.

## 9.2 Pembagian Kerja Anggota

**Tabel 18.** Kontribusi anggota kelompok

| **Anggota** | **Peran** | **Kontribusi utama** |
| --- | --- | --- |
| Moh. Alif Sahbana (20241230022) | Anggota tim | Berkontribusi bersama dalam observasi, perancangan, pengembangan prototype, pengujian, validasi mitra, dan penyusunan laporan. |
| Moh. Ma’mon (20241230014) | Anggota tim | Berkontribusi bersama dalam observasi, perancangan, pengembangan prototype, pengujian, validasi mitra, dan penyusunan laporan. |
| Roni Ariansyah (20241230023) | Anggota tim | Berkontribusi bersama dalam observasi, perancangan, pengembangan prototype, pengujian, validasi mitra, dan penyusunan laporan. |

# Daftar Pustaka

Osterwalder, A., & Pigneur, Y. (2010). Business Model Generation: A Handbook for Visionaries, Game Changers, and Challengers. Hoboken, NJ: John Wiley & Sons.

Kelompok 6. (2026). Laporan Business Model Canvas (BMC): Catetin, Aplikasi Pencatatan Pesanan Digital untuk UMKM Jus Buah. Universitas Islam Madura. (Laporan tugas tidak dipublikasikan).

Kelompok 6. (2026). PRD Catetin versi 2.0, Design Catetin versi 2.0, dan Tech Stack Aplikasi Catetin. Dokumen perancangan proyek internal.

Flutter. (n.d.). Flutter documentation. https://docs.flutter.dev/ ; Dart. (n.d.). Dart documentation. https://dart.dev/ ; Provider. (n.d.). provider package. https://pub.dev/packages/provider ; sqflite. (n.d.). sqflite package. https://pub.dev/packages/sqflite

# Lampiran

**Tabel 19.** Daftar lampiran

| **Lampiran** | **Isi** | **Keterangan** |
| --- | --- | --- |
| Lampiran A | Bukti izin atau persetujuan mitra | [Tempelkan foto/surat/chat persetujuan mitra; samarkan nomor pribadi. Jika belum ada, minta izin sebelum uji coba.] |
| Lampiran B | Instrumen dan dokumentasi validasi (pertanyaan, hasil survei/wawancara) | [Gunakan pertanyaan validasi yang disediakan setelah tabel ini; lampirkan jawaban dan bukti dari minimal 5 responden.] |
| Lampiran C | Tangkapan layar tambahan dan skenario uji lengkap | [Tempelkan screenshot Catat, Kelola Menu, Kustomisasi, Cek Ulang, Antrean, Riwayat, dan hasil uji aktual. Samarkan data sensitif.] |
| Lampiran D | Struktur basis data atau potongan kode penting | [Lampirkan struktur tabel aktual menus, orders, order_items dan potongan kode repository/provider yang relevan. Cocokkan ERD dengan database aktual.] |
| Lampiran E | Tautan prototype dan video demo (jika ada) | [Isi tautan repository, file APK, atau video demo yang dapat diakses dosen; sertakan petunjuk instalasi/uji.] |

.

# Pernyataan Kelompok

Kami menyatakan bahwa rancangan dan prototype sistem informasi dalam laporan ini disusun oleh kelompok berdasarkan hasil observasi UMKM Jus Buah, BMC, dan dokumen perancangan sistem. Hasil pengujian dan validasi dicantumkan sesuai kegiatan yang benar-benar telah dilaksanakan; kegiatan yang belum dilakukan dinyatakan belum dilakukan. Data mitra dan pelanggan yang bersifat pribadi disamarkan, sumber yang digunakan dicantumkan, dan persetujuan mitra atas informasi maupun dokumentasi dipastikan sebelum laporan diserahkan.

Pamekasan, 1 Desember 2026

| Anggota 1  <br>Moh. Alif Sahbana  <br>20241230022 | Anggota 2  <br>Moh. Ma’mon  <br>20241230014 | Anggota 3  <br>Roni Ariansyah  <br>20241230023 |
| --- | --- | --- |

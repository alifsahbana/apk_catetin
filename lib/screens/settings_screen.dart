import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme.dart';
import 'manage_menu_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _storeName = 'Toko Sehat Juice';
  String _storeTagline = 'Jus Segar, Hidup Sehat';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Pengaturan'),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Store Profile Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.borderColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.storefront_rounded,
                    color: AppTheme.primaryGreen,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _storeName,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _storeTagline,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: Color(0xFF64748B), size: 20),
                  onPressed: _editStoreInfo,
                  tooltip: 'Edit Profil Toko',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Menu Actions List
          _SettingsGroup(
            items: [
              _SettingsItem(
                icon: Icons.menu_book_rounded,
                title: 'Kelola Menu',
                subtitle: 'Tambah, ubah harga, dan nonaktifkan menu',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ManageMenuScreen()),
                  );
                },
              ),
              _SettingsItem(
                icon: Icons.store_rounded,
                title: 'Informasi Toko',
                subtitle: 'Nama toko, alamat, dan kontak penjual',
                onTap: _editStoreInfo,
              ),
              _SettingsItem(
                icon: Icons.settings_rounded,
                title: 'Pengaturan Aplikasi',
                subtitle: 'Tema, format rupiah, dan preferensi',
                onTap: () => _showSimpleDialog(
                  'Pengaturan Aplikasi',
                  'Format mata uang: Rupiah (Rp)\nBahasa: Indonesia\nMode offline: Aktif',
                ),
              ),
              _SettingsItem(
                icon: Icons.help_outline_rounded,
                title: 'Bantuan & Panduan',
                subtitle: 'Panduan cepat operasional pesanan kasir',
                onTap: () => _showSimpleDialog(
                  'Panduan Penggunaan',
                  '1. Catat Pesanan: Pilih varian jus, atur gula & es.\n'
                  '2. Cek Ulang: Tinjau total & nama sebelum antrean.\n'
                  '3. Antrean: Buat pesanan & centang item.\n'
                  '4. Selesai: Serahkan pesanan untuk dicatat di riwayat omset.',
                ),
              ),
              _SettingsItem(
                icon: Icons.info_outline_rounded,
                title: 'Tentang Catetin',
                subtitle: 'Versi 2.0 (Fresh Minimalist POS)',
                onTap: () => _showSimpleDialog(
                  'Tentang Catetin',
                  'Catetin v2.0\nAplikasi pencatatan pesanan digital untuk UMKM jus buah & minuman segar.\nSimple. Cepat. Bermanfaat.',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Bottom Thank You Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFDCFCE7),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryGreen,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Terima kasih',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: const Color(0xFF166534),
                        ),
                      ),
                      Text(
                        'sudah menggunakan Catetin!',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: const Color(0xFF15803D),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _editStoreInfo() {
    final nameCtrl = TextEditingController(text: _storeName);
    final tagCtrl = TextEditingController(text: _storeTagline);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Informasi Toko', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Toko / Kedai'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tagCtrl,
              decoration: const InputDecoration(labelText: 'Tagline / Slogan'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              setState(() {
                _storeName = nameCtrl.text.trim().isEmpty ? _storeName : nameCtrl.text.trim();
                _storeTagline = tagCtrl.text.trim().isEmpty ? _storeTagline : tagCtrl.text.trim();
              });
              Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showSimpleDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        content: Text(message, style: const TextStyle(height: 1.4)),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<_SettingsItem> items;

  const _SettingsGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, _) => const Divider(height: 1, indent: 56),
        itemBuilder: (_, idx) => items[idx],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF475569), size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF0F172A),
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF64748B)),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF94A3B8)),
    );
  }
}

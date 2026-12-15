import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/order_record.dart';
import '../providers/order_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/menu_image.dart';

class ActiveQueueScreen extends StatefulWidget {
  const ActiveQueueScreen({super.key});

  @override
  State<ActiveQueueScreen> createState() => _ActiveQueueScreenState();
}

class _ActiveQueueScreenState extends State<ActiveQueueScreen> {
  bool _showActiveTab = true; // true = Aktif, false = Selesai

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Antrean Pesanan',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            color: const Color(0xFF0F172A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: Color(0xFF475569)),
            tooltip: 'Notifikasi',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Tidak ada notifikasi baru.'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProv, _) {
          final activeOrders = orderProv.activeOrders;
          final completedOrders = orderProv.completedOrders;

          return Column(
            children: [
              // Segmented Tab Pills: "Aktif (X)" | "Selesai"
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: Row(
                    children: [
                      // Tab Aktif
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(() => _showActiveTab = true),
                          borderRadius: BorderRadius.circular(18),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            decoration: BoxDecoration(
                              color: _showActiveTab ? AppTheme.primaryGreen : Colors.transparent,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Aktif (${activeOrders.length})',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: _showActiveTab ? Colors.white : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Tab Selesai
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(() => _showActiveTab = false),
                          borderRadius: BorderRadius.circular(18),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            decoration: BoxDecoration(
                              color: !_showActiveTab ? AppTheme.primaryGreen : Colors.transparent,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Selesai',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: !_showActiveTab ? Colors.white : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Orders List
              Expanded(
                child: _showActiveTab
                    ? (activeOrders.isEmpty
                        ? const EmptyStateWidget(
                            emoji: '🧃',
                            title: 'Tidak Ada Antrean Aktif',
                            description: 'Belum ada pesanan yang sedang menunggu diracik. Tambah pesanan di tab Catat.',
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            itemCount: activeOrders.length,
                            itemBuilder: (context, idx) {
                              return _MockupQueueCard(
                                order: activeOrders[idx],
                                isCompletedTab: false,
                                onComplete: () => _handleComplete(activeOrders[idx]),
                              );
                            },
                          ))
                    : (completedOrders.isEmpty
                        ? const EmptyStateWidget(
                            emoji: '✅',
                            title: 'Belum Ada Pesanan Selesai',
                            description: 'Pesanan yang telah diserahkan hari ini akan muncul di sini.',
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            itemCount: completedOrders.length,
                            itemBuilder: (context, idx) {
                              return _MockupQueueCard(
                                order: completedOrders[idx],
                                isCompletedTab: true,
                                onComplete: () {},
                              );
                            },
                          )),
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleComplete(OrderRecord order) async {
    final orderProv = context.read<OrderProvider>();
    final success = await orderProv.completeOrder(order.id!);
    if (mounted && success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${order.displayName} selesai & diserahkan!'),
          backgroundColor: AppTheme.primaryGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

class _MockupQueueCard extends StatelessWidget {
  final OrderRecord order;
  final bool isCompletedTab;
  final VoidCallback onComplete;

  const _MockupQueueCard({
    required this.order,
    required this.isCompletedTab,
    required this.onComplete,
  });

  String _formatTimeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Baru saja';
    if (diff.inMinutes < 60) return '${diff.inMinutes} mnt lalu';
    return CurrencyFormatter.formatTime(dt);
  }

  String? _resolveItemImage(String name, String? currentImage) {
    if (currentImage != null && currentImage.isNotEmpty) return currentImage;
    final lower = name.toLowerCase();
    if (lower.contains('alpukat')) return 'assets/images/jus_alpukat.png';
    if (lower.contains('mangga')) return 'assets/images/jus_mangga.png';
    if (lower.contains('jeruk')) return 'assets/images/jus_jeruk.png';
    if (lower.contains('straw') || lower.contains('strob')) return 'assets/images/jus_strawberry.png';
    if (lower.contains('semangka')) return 'assets/images/jus_semangka.png';
    if (lower.contains('melon')) return 'assets/images/jus_melon.png';
    if (lower.contains('squash')) return 'assets/images/orange_squash.png';
    if (lower.contains('teh')) return 'assets/images/es_teh.png';
    return null;
  }

  Widget _buildSugarBadge(String sugar) {
    final isNone = sugar == 'Tanpa' || sugar == 'Tanpa Gula';
    final isLess = sugar == 'Sedikit' || sugar == 'Sedikit Gula';

    Color bg;
    Color border;
    Color text;
    String label;
    IconData icon;

    if (isNone) {
      bg = const Color(0xFFFEE2E2);
      border = const Color(0xFFFCA5A5);
      text = const Color(0xFFDC2626);
      label = 'Tanpa Gula';
      icon = Icons.block_rounded;
    } else if (isLess) {
      bg = const Color(0xFFFEF3C7);
      border = const Color(0xFFFDE68A);
      text = const Color(0xFFD97706);
      label = 'Sedikit Gula';
      icon = Icons.water_drop_outlined;
    } else {
      bg = const Color(0xFFF1F5F9);
      border = const Color(0xFFE2E8F0);
      text = const Color(0xFF475569);
      label = 'Gula Normal';
      icon = Icons.check_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: text),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMilkBadge(String milk) {
    final isNoMilk = milk == 'Tanpa Susu';
    final bg = isNoMilk ? const Color(0xFFFEE2E2) : const Color(0xFFF1F5F9);
    final border = isNoMilk ? const Color(0xFFFCA5A5) : const Color(0xFFE2E8F0);
    final text = isNoMilk ? const Color(0xFFDC2626) : const Color(0xFF475569);
    final icon = isNoMilk ? Icons.block_rounded : Icons.check_rounded;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: text),
          const SizedBox(width: 4),
          Text(
            milk,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIceBadge(String ice) {
    final isNone = ice == 'Tanpa' || ice == 'Tanpa Es';
    final isLess = ice == 'Sedikit' || ice == 'Sedikit Es';

    Color bg;
    Color border;
    Color text;
    String label;
    IconData icon;

    if (isNone) {
      bg = const Color(0xFFFEE2E2);
      border = const Color(0xFFFCA5A5);
      text = const Color(0xFFDC2626);
      label = 'Tanpa Es';
      icon = Icons.block_rounded;
    } else if (isLess) {
      bg = const Color(0xFFFEF3C7);
      border = const Color(0xFFFDE68A);
      text = const Color(0xFFD97706);
      label = 'Sedikit Es';
      icon = Icons.ac_unit_rounded;
    } else {
      bg = const Color(0xFFF1F5F9);
      border = const Color(0xFFE2E8F0);
      text = const Color(0xFF475569);
      label = 'Es Normal';
      icon = Icons.ac_unit_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: text),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: text,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final formattedQueue = '#${order.queueNumber.toString().padLeft(3, '0')}';
    final totalCups = order.items.fold(0, (sum, item) => sum + item.qty);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header: Nomor Antrean, Waktu, & Pelanggan ──────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Nomor Antrean (Besar & Tegas)
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFF86EFAC)),
                    ),
                    child: Text(
                      formattedQueue,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primaryGreenDark,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    order.displayName,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),

              // Waktu Pemesanan
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time_rounded, size: 12, color: Color(0xFF64748B)),
                    const SizedBox(width: 4),
                    Text(
                      _formatTimeAgo(order.createdAt),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 12),

          // ── Daftar Menu Pesanan (Lebih Besar & Mencolok) ───────────────────
          ...order.items.map((item) {
            final imagePath = _resolveItemImage(item.menuSnapshot, item.imageAsset);

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Thumbnail Gambar Minuman
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: MenuImage(
                          imageSource: imagePath,
                          fallbackEmoji: item.emoji,
                          fallbackFontSize: 22,
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Nama Menu (Paling Mencolok & Paling Besar)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.menuSnapshot,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF0F172A),
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              CurrencyFormatter.format(item.priceSnapshot),
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Badge Jumlah Porsi (Contoh: 1x, 2x)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFF86EFAC)),
                        ),
                        child: Text(
                          '${item.qty}x',
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF166534),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Deskripsi Pemesanan: Gula, Susu & Es Chips
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      _buildSugarBadge(item.sugar),
                      _buildMilkBadge(item.milk),
                      _buildIceBadge(item.ice),
                    ],
                  ),

                  // Catatan Khusus Pembeli (jika ada)
                  if (item.note.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFBEB),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFDE68A)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.edit_note_rounded, size: 16, color: Color(0xFFB45309)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Catatan: "${item.note}"',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                fontStyle: FontStyle.italic,
                                color: const Color(0xFF92400E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),

          // Ringkasan Total
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Pesanan ($totalCups Gelas)',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                ),
                Text(
                  CurrencyFormatter.format(order.totalPrice),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.primaryGreenDark,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ── Tombol Selesai & Serahkan ──────────────────────────────────────
          if (!isCompletedTab)
            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton.icon(
                onPressed: onComplete,
                icon: const Icon(Icons.check_circle_rounded, size: 18),
                label: Text(
                  'Selesai & Serahkan',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFBBF7D0)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle_rounded, size: 16, color: Color(0xFF166534)),
                  const SizedBox(width: 6),
                  Text(
                    'Pesanan Selesai • ${order.completedAt != null ? CurrencyFormatter.formatTime(order.completedAt!) : "-"}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF166534),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

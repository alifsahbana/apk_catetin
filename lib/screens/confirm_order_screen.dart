import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/order_item.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../widgets/menu_image.dart';

class ConfirmOrderScreen extends StatefulWidget {
  const ConfirmOrderScreen({super.key});

  @override
  State<ConfirmOrderScreen> createState() => _ConfirmOrderScreenState();
}

class _ConfirmOrderScreenState extends State<ConfirmOrderScreen> {
  late TextEditingController _nameController;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final cart = context.read<CartProvider>();
    _nameController = TextEditingController(text: cart.customerName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: Text(
          'Konfirmasi Pesanan',
          style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppTheme.primaryGreen,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          tooltip: 'Kembali (Ubah Pesanan)',
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          if (cart.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🛒', style: TextStyle(fontSize: 60)),
                  const SizedBox(height: 16),
                  Text(
                    'Keranjang Kosong',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  const Text('Silakan pilih menu jus terlebih dahulu.'),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Pilih Menu'),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  children: [
                    // Section 1 Label
                    Padding(
                      padding: const EdgeInsets.only(left: 2, bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'CEK ULANG PESANAN',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.7,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          Text(
                            '${cart.totalItems} Gelas',
                            style: GoogleFonts.poppins(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primaryGreenDark,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // 1. Order Items Cards
                    ...cart.items.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final item = entry.value;
                      return _MockupConfirmItemCard(
                        item: item,
                        onDelete: () => cart.removeItem(idx),
                        onIncrease: () => cart.increaseQty(idx),
                        onDecrease: () => cart.decreaseQty(idx),
                      );
                    }),
                    const SizedBox(height: 16),

                    // Section 2 Label
                    Padding(
                      padding: const EdgeInsets.only(left: 2, bottom: 8),
                      child: Text(
                        'RINGKASAN PEMBAYARAN',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                          color: const Color(0xFF64748B),
                        ),
                      ),
                    ),

                    // 2. Price Summary Box
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subtotal',
                                style: GoogleFonts.poppins(fontSize: 13.5, color: const Color(0xFF475569)),
                              ),
                              Text(
                                CurrencyFormatter.format(cart.totalPrice),
                                style: GoogleFonts.poppins(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Diskon',
                                style: GoogleFonts.poppins(fontSize: 13.5, color: const Color(0xFF475569)),
                              ),
                              Text(
                                '- Rp 0',
                                style: GoogleFonts.poppins(fontSize: 13.5, color: const Color(0xFF64748B)),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total',
                                style: GoogleFonts.poppins(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                              Text(
                                CurrencyFormatter.format(cart.totalPrice),
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.primaryGreen,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // 3. Nama Pelanggan (Opsional)
                    Padding(
                      padding: const EdgeInsets.only(left: 2, bottom: 8),
                      child: Row(
                        children: [
                          Text(
                            'NAMA PELANGGAN',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.7,
                              color: const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '(Opsional)',
                            style: GoogleFonts.poppins(fontSize: 11, color: const Color(0xFF94A3B8)),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: TextField(
                        controller: _nameController,
                        onChanged: (val) => cart.setCustomerName(val),
                        decoration: InputDecoration(
                          hintText: 'Pelanggan umum',
                          hintStyle: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF94A3B8)),
                          prefixIcon: const Icon(Icons.person_outline_rounded, color: Color(0xFF94A3B8)),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 4. Bottom Action Buttons: Ubah Pesanan & Pesanan Benar
              Container(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: const Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      // Ubah Pesanan
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isSubmitting ? null : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFCBD5E1)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            minimumSize: const Size(0, 48),
                          ),
                          child: Text(
                            'Ubah Pesanan',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF475569),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Pesanan Benar
                      Expanded(
                        child: FilledButton(
                          onPressed: _isSubmitting ? null : () => _submitOrder(cart),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.primaryGreen,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            minimumSize: const Size(0, 48),
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                )
                              : Text(
                                  'Pesanan Benar',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _submitOrder(CartProvider cart) async {
    setState(() => _isSubmitting = true);
    final orderProv = context.read<OrderProvider>();

    try {
      final savedOrder = await orderProv.submitOrder(
        items: cart.items,
        customerName: _nameController.text.trim(),
      );

      if (!mounted) return;

      if (savedOrder != null) {
        cart.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Pesanan ${savedOrder.displayName} masuk ke Antrean!',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.primaryGreen,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(orderProv.errorMessage ?? 'Gagal menyimpan pesanan.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }
}

class _MockupConfirmItemCard extends StatelessWidget {
  final OrderItem item;
  final VoidCallback onDelete;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const _MockupConfirmItemCard({
    required this.item,
    required this.onDelete,
    required this.onIncrease,
    required this.onDecrease,
  });

  Widget _buildOptionBadge({
    required IconData icon,
    required String label,
    required Color bg,
    required Color border,
    required Color text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: text),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSugarBadge(String sugar) {
    final isNone = sugar == 'Tanpa' || sugar == 'Tanpa Gula';
    final isLess = sugar == 'Sedikit' || sugar == 'Sedikit Gula';
    if (isNone) {
      return _buildOptionBadge(
        icon: Icons.block_rounded,
        label: 'Tanpa Gula',
        bg: const Color(0xFFFEE2E2),
        border: const Color(0xFFFCA5A5),
        text: const Color(0xFFDC2626),
      );
    }
    if (isLess) {
      return _buildOptionBadge(
        icon: Icons.water_drop_outlined,
        label: 'Sedikit Gula',
        bg: const Color(0xFFFEF3C7),
        border: const Color(0xFFFDE68A),
        text: const Color(0xFFD97706),
      );
    }
    return _buildOptionBadge(
      icon: Icons.check_rounded,
      label: 'Gula Normal',
      bg: const Color(0xFFF1F5F9),
      border: const Color(0xFFE2E8F0),
      text: const Color(0xFF334155),
    );
  }

  Widget _buildMilkBadge(String milk) {
    final isNoMilk = milk == 'Tanpa Susu';
    return _buildOptionBadge(
      icon: isNoMilk ? Icons.block_rounded : Icons.check_rounded,
      label: milk,
      bg: isNoMilk ? const Color(0xFFFEE2E2) : const Color(0xFFF1F5F9),
      border: isNoMilk ? const Color(0xFFFCA5A5) : const Color(0xFFE2E8F0),
      text: isNoMilk ? const Color(0xFFDC2626) : const Color(0xFF334155),
    );
  }

  Widget _buildIceBadge(String ice) {
    final isNone = ice == 'Tanpa' || ice == 'Tanpa Es';
    final isLess = ice == 'Sedikit' || ice == 'Sedikit Es';
    if (isNone) {
      return _buildOptionBadge(
        icon: Icons.block_rounded,
        label: 'Tanpa Es',
        bg: const Color(0xFFFEE2E2),
        border: const Color(0xFFFCA5A5),
        text: const Color(0xFFDC2626),
      );
    }
    if (isLess) {
      return _buildOptionBadge(
        icon: Icons.ac_unit_rounded,
        label: 'Sedikit Es',
        bg: const Color(0xFFFEF3C7),
        border: const Color(0xFFFDE68A),
        text: const Color(0xFFD97706),
      );
    }
    return _buildOptionBadge(
      icon: Icons.ac_unit_rounded,
      label: 'Es Normal',
      bg: const Color(0xFFF1F5F9),
      border: const Color(0xFFE2E8F0),
      text: const Color(0xFF334155),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Baris 1: Foto, Nama Menu, Harga & Stepper Jumlah
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                clipBehavior: Clip.antiAlias,
                child: MenuImage(
                  imageSource: item.imageAsset,
                  fallbackEmoji: item.emoji,
                  fallbackFontSize: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.menuSnapshot,
                      style: GoogleFonts.poppins(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF0F172A),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${item.qty} × ${CurrencyFormatter.format(item.priceSnapshot)}',
                      style: GoogleFonts.poppins(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.primaryGreenDark,
                      ),
                    ),
                  ],
                ),
              ),
              // Stepper jumlah (- qty +) langsung di kartu konfirmasi
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: onDecrease,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          item.qty <= 1 ? Icons.delete_outline_rounded : Icons.remove_rounded,
                          size: 16,
                          color: item.qty <= 1 ? const Color(0xFFDC2626) : const Color(0xFF475569),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '${item.qty}',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: onIncrease,
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.add_rounded,
                          size: 16,
                          color: AppTheme.primaryGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 10),

          // Baris 2: Badge Gula, Susu, dan Es yang Menonjol & Mudah Dibaca
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _buildSugarBadge(item.sugar),
              _buildMilkBadge(item.milk),
              _buildIceBadge(item.ice),
            ],
          ),

          // Baris 3: Catatan Khusus (jika ada)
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
                        fontSize: 11.5,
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
  }
}

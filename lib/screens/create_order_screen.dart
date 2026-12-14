import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/juice_menu.dart';
import '../providers/cart_provider.dart';
import '../providers/menu_provider.dart';
import '../widgets/curved_header.dart';
import '../widgets/empty_state.dart';
import '../widgets/juice_card.dart';
import '../widgets/customize_sheet.dart';
import '../widgets/menu_edit_dialog.dart';
import 'confirm_order_screen.dart';
import 'settings_screen.dart';

class CreateOrderScreen extends StatefulWidget {
  const CreateOrderScreen({super.key});

  @override
  State<CreateOrderScreen> createState() => _CreateOrderScreenState();
}

class _CreateOrderScreenState extends State<CreateOrderScreen> {
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _getFormattedDate() {
    final now = DateTime.now();
    try {
      return DateFormat('EEE, d MMM yyyy', 'id_ID').format(now);
    } catch (_) {
      return DateFormat('EEE, d MMM yyyy').format(now);
    }
  }

  void _showManageCategoriesDialog(BuildContext context) {
    final catCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => Consumer<MenuProvider>(
        builder: (ctx, menuProv, _) {
          final editableCategories =
              menuProv.categories.where((c) => c != 'Semua').toList();

          return AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            title: Row(
              children: [
                const Icon(Icons.tune_rounded, color: AppTheme.primaryGreen, size: 22),
                const SizedBox(width: 8),
                Text(
                  'Atur Kategori',
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            content: SizedBox(
              width: 320,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Tambah Kategori Baru
                    Text(
                      'Tambah Kategori Baru',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: catCtrl,
                            decoration: const InputDecoration(
                              hintText: 'Misal: Smoothies, Boba...',
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            ),
                            textCapitalization: TextCapitalization.words,
                            onSubmitted: (_) {
                              final newCat = catCtrl.text.trim();
                              if (newCat.isNotEmpty) {
                                menuProv.addCategory(newCat);
                                catCtrl.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Kategori "$newCat" berhasil ditambahkan!'),
                                    backgroundColor: AppTheme.primaryGreen,
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        FilledButton(
                          onPressed: () {
                            final newCat = catCtrl.text.trim();
                            if (newCat.isEmpty) return;
                            menuProv.addCategory(newCat);
                            catCtrl.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Kategori "$newCat" berhasil ditambahkan!'),
                                backgroundColor: AppTheme.primaryGreen,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppTheme.primaryGreen,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                            minimumSize: Size.zero,
                          ),
                          child: const Text('Tambah'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 12),

                    // 2. Daftar Kategori (dengan tombol hapus)
                    Text(
                      'Daftar Kategori (${editableCategories.length})',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (editableCategories.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          'Belum ada kategori tambahan.',
                          style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF94A3B8)),
                        ),
                      )
                    else
                      ...editableCategories.map((cat) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.label_outline_rounded, size: 16, color: AppTheme.primaryGreen),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  cat,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Color(0xFFDC2626),
                                  size: 20,
                                ),
                                tooltip: 'Hapus kategori $cat',
                                visualDensity: VisualDensity.compact,
                                onPressed: () => _confirmDeleteCategory(context, cat),
                              ),
                            ],
                          ),
                        );
                      }),
                  ],
                ),
              ),
            ),
            actions: [
              FilledButton(
                onPressed: () => Navigator.pop(ctx),
                style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryGreen),
                child: const Text('Selesai'),
              ),
            ],
          );
        },
      ),
    );
  }

  void _confirmDeleteCategory(BuildContext context, String cat) {
    if (cat == 'Semua') return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Hapus Kategori "$cat"?', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        content: Text(
          'Kategori "$cat" akan dihapus dari barisan filter. Menu jus di dalamnya tetap aman dan tidak terhapus.',
          style: const TextStyle(height: 1.4),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              context.read<MenuProvider>().deleteCategory(cat);
              if (_selectedCategory == cat) {
                setState(() => _selectedCategory = 'Semua');
              }
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Kategori "$cat" berhasil dihapus.'),
                  backgroundColor: const Color(0xFFDC2626),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFDC2626)),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Consumer<MenuProvider>(
        builder: (context, menuProv, _) {
          final categories = menuProv.categories;

          final filteredMenus = menuProv.activeMenus.where((m) {
            final matchCategory = _selectedCategory == 'Semua' || m.category == _selectedCategory;
            final matchQuery = _searchQuery.isEmpty ||
                m.name.toLowerCase().contains(_searchQuery.toLowerCase());
            return matchCategory && matchQuery;
          }).toList();

          return Stack(
            children: [
              CustomScrollView(
                    slivers: [
                      // 1. Curved Green Header
                      SliverToBoxAdapter(
                        child: CurvedHeader(
                          height: 175,
                          child: SafeArea(
                            bottom: false,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(18, 10, 14, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Top Bar: Logo & Storefront button
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(alpha: 0.2),
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(Icons.eco_rounded, color: Colors.white, size: 20),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Catetin',
                                            style: GoogleFonts.poppins(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w800,
                                              color: Colors.white,
                                              letterSpacing: -0.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          // Tombol Cepat Tambah Jus di Header
                                          InkWell(
                                            onTap: () => MenuEditDialog.show(context),
                                            borderRadius: BorderRadius.circular(10),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withValues(alpha: 0.18),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(Icons.add_rounded, color: Colors.white, size: 16),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    'Tambah Jus',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          // Storefront icon button
                                          IconButton(
                                            icon: Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withValues(alpha: 0.18),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: const Icon(Icons.storefront_rounded, color: Colors.white, size: 18),
                                            ),
                                            tooltip: 'Pengaturan & Toko',
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(builder: (_) => const SettingsScreen()),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),

                                  // Greeting & Date
                                  Text(
                                    'Halo, Semangat berjualan! 👏',
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _getFormattedDate(),
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFFBBF7D0),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 2. Search Bar
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.02),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: (val) => setState(() => _searchQuery = val.trim()),
                              decoration: InputDecoration(
                                hintText: 'Cari menu...',
                                hintStyle: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF94A3B8)),
                                prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF94A3B8), size: 20),
                                suffixIcon: _searchQuery.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear_rounded, size: 16),
                                        onPressed: () {
                                          _searchCtrl.clear();
                                          setState(() => _searchQuery = '');
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 3. Dynamic Category Chips Bar (Can be Added & Filtered)
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 38,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            children: [
                              // Categories Pills (bersih tanpa tombol × agar aman dari salah pencet)
                              for (final cat in categories)
                                Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: InkWell(
                                    onTap: () => setState(() => _selectedCategory = cat),
                                    borderRadius: BorderRadius.circular(18),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 150),
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: _selectedCategory == cat
                                            ? AppTheme.primaryGreen
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: _selectedCategory == cat
                                              ? AppTheme.primaryGreen
                                              : const Color(0xFFE2E8F0),
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        cat,
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: _selectedCategory == cat
                                              ? Colors.white
                                              : const Color(0xFF475569),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                              // Tombol: "Atur Kategori" (Tambah & Hapus kategori secara aman)
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: InkWell(
                                  onTap: () => _showManageCategoriesDialog(context),
                                  borderRadius: BorderRadius.circular(18),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF0FDF4),
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(color: const Color(0xFF86EFAC)),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.tune_rounded, size: 14, color: AppTheme.primaryGreen),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Atur Kategori',
                                          style: GoogleFonts.poppins(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF166534),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // Tombol: "+ Menu Baru"
                              InkWell(
                                onTap: () => MenuEditDialog.show(context),
                                borderRadius: BorderRadius.circular(18),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: const Color(0xFF86EFAC)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.add_circle_rounded, size: 14, color: AppTheme.primaryGreen),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Menu Baru',
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF166534),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SliverToBoxAdapter(child: SizedBox(height: 12)),

                      // 4. Symmetrical Compact Product Grid (3 Columns)
                      if (filteredMenus.isEmpty)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: EmptyStateWidget(
                            emoji: '🍹',
                            title: 'Belum Ada Menu di Kategori "$_selectedCategory"',
                            description: 'Tekan tombol di bawah untuk menambahkan jus/minuman ke kategori ini.',
                            action: FilledButton.icon(
                              onPressed: () => MenuEditDialog.show(context),
                              icon: const Icon(Icons.add_rounded),
                              label: Text('Tambah ke $_selectedCategory'),
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(14, 0, 14, 96),
                          sliver: SliverGrid(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              childAspectRatio: 0.74,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, idx) {
                                if (idx == filteredMenus.length) {
                                  return _AddJuiceGridCard(
                                    onTap: () => MenuEditDialog.show(context),
                                  );
                                }

                                final menu = filteredMenus[idx];
                                return JuiceCard(
                                  menu: menu,
                                  onTap: () => _openCustomizeSheet(context, menu),
                                  onEdit: () => MenuEditDialog.show(context, existing: menu),
                                );
                              },
                              childCount: filteredMenus.length + 1,
                            ),
                          ),
                        ),
                    ],
                  ),

                  // 5. Floating Cart Bar
                  Consumer<CartProvider>(
                    builder: (context, cart, _) {
                      if (cart.isEmpty) return const SizedBox.shrink();
                      return Positioned(
                        left: 14,
                        right: 14,
                        bottom: 12,
                        child: _MockupCartBar(
                          totalCups: cart.totalItems,
                          totalPrice: cart.totalPrice,
                          onCheckout: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const ConfirmOrderScreen(),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
    );
  }

  void _openCustomizeSheet(BuildContext context, JuiceMenu menu) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CustomizeSheet(menu: menu),
    );
  }
}

class _AddJuiceGridCard extends StatelessWidget {
  final VoidCallback onTap;

  const _AddJuiceGridCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            color: const Color(0xFFF0FDF4),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF86EFAC),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: AppTheme.primaryGreen,
                  size: 24,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tambah\nJus Baru',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF166534),
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MockupCartBar extends StatelessWidget {
  final int totalCups;
  final int totalPrice;
  final VoidCallback onCheckout;

  const _MockupCartBar({
    required this.totalCups,
    required this.totalPrice,
    required this.onCheckout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Badge(
            label: Text(
              '$totalCups',
              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
            ),
            backgroundColor: Colors.red,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.shopping_cart_outlined, color: AppTheme.primaryGreen, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total',
                  style: GoogleFonts.poppins(color: const Color(0xFF64748B), fontSize: 11),
                ),
                Text(
                  CurrencyFormatter.format(totalPrice),
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF0F172A),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          FilledButton(
            onPressed: onCheckout,
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.primaryGreen,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              minimumSize: const Size(0, 42),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Lanjut',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 13),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward_rounded, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../models/juice_menu.dart';
import '../providers/menu_provider.dart';
import 'menu_image.dart';

class MenuEditDialog extends StatefulWidget {
  final JuiceMenu? existing;

  const MenuEditDialog({super.key, this.existing});

  static Future<void> show(BuildContext context, {JuiceMenu? existing}) {
    return showDialog(
      context: context,
      builder: (ctx) => MenuEditDialog(existing: existing),
    );
  }

  @override
  State<MenuEditDialog> createState() => _MenuEditDialogState();
}

class _MenuEditDialogState extends State<MenuEditDialog> {
  late TextEditingController _nameCtrl;
  late TextEditingController _priceCtrl;
  late String _selectedEmoji;
  late String _selectedCategory;
  String? _selectedImage;

  final ImagePicker _picker = ImagePicker();
  bool _isPickingImage = false;

  final List<Map<String, String>> _availableImages = [
    {'name': 'Alpukat', 'path': 'assets/images/jus_alpukat.png', 'emoji': '🥑'},
    {'name': 'Melon', 'path': 'assets/images/jus_melon.png', 'emoji': '🍈'},
    {'name': 'Wortel', 'path': 'assets/images/jus_wortel.png', 'emoji': '🥕'},
    {'name': 'Nanas', 'path': 'assets/images/jus_nanas.png', 'emoji': '🍍'},
    {'name': 'Tomat', 'path': 'assets/images/jus_tomat.png', 'emoji': '🍅'},
    {'name': 'Jeruk', 'path': 'assets/images/jus_jeruk.png', 'emoji': '🍊'},
    {'name': 'Mangga', 'path': 'assets/images/jus_mangga.png', 'emoji': '🥭'},
    {'name': 'Strawberry', 'path': 'assets/images/jus_strawberry.png', 'emoji': '🍓'},
    {'name': 'Semangka', 'path': 'assets/images/jus_semangka.png', 'emoji': '🍉'},
    {'name': 'Es Kopi / Coklat', 'path': 'assets/images/es_kopi_susu.png', 'emoji': '☕'},
    {'name': 'Kopi Hitam', 'path': 'assets/images/kopi_hitam.png', 'emoji': '☕'},
    {'name': 'Squash', 'path': 'assets/images/orange_squash.png', 'emoji': '🍹'},
    {'name': 'Es Teh', 'path': 'assets/images/es_teh.png', 'emoji': '🍵'},
  ];

  Future<Uint8List> _compressImageBytes(Uint8List rawBytes) async {
    try {
      final codec = await ui.instantiateImageCodec(
        rawBytes,
        targetWidth: 220,
      );
      final frame = await codec.getNextFrame();
      final byteData = await frame.image.toByteData(format: ui.ImageByteFormat.png);
      frame.image.dispose();
      codec.dispose();
      if (byteData != null) {
        return byteData.buffer.asUint8List();
      }
    } catch (_) {
      // Fallback ke bytes asli jika codec gagal
    }
    return rawBytes;
  }

  Future<void> _pickCustomImage() async {
    if (_isPickingImage) return;
    setState(() => _isPickingImage = true);
    try {
      final XFile? file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 400,
        maxHeight: 400,
        imageQuality: 75,
      );
      if (file == null) return;

      final rawBytes = await file.readAsBytes();
      final compressedBytes = await _compressImageBytes(rawBytes);
      final dataUri = 'data:image/png;base64,${base64Encode(compressedBytes)}';

      if (mounted) {
        setState(() {
          _selectedImage = dataUri;
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memilih foto: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isPickingImage = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _priceCtrl = TextEditingController(
      text: widget.existing != null ? '${widget.existing!.price}' : '',
    );
    _selectedEmoji = widget.existing?.emoji ?? '🍹';
    _selectedCategory = widget.existing?.category ?? 'Jus Buah';
    _selectedImage = widget.existing != null
        ? widget.existing!.imageAsset
        : 'assets/images/jus_alpukat.png';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  void _promptNewCategory(BuildContext context) {
    final catCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Kategori Baru', style: GoogleFonts.poppins(fontWeight: FontWeight.w700)),
        content: TextField(
          controller: catCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Nama Kategori',
            hintText: 'Misal: Smoothies, Kopi, Susu...',
          ),
          textCapitalization: TextCapitalization.words,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              final newCat = catCtrl.text.trim();
              if (newCat.isNotEmpty) {
                context.read<MenuProvider>().addCategory(newCat);
                setState(() => _selectedCategory = newCat);
              }
              Navigator.pop(ctx);
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    final menuProv = context.watch<MenuProvider>();
    final selectableCategories = menuProv.categories.where((c) => c != 'Semua').toList();

    if (!selectableCategories.contains(_selectedCategory)) {
      selectableCategories.add(_selectedCategory);
    }

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Row(
        children: [
          Icon(
            isEditing ? Icons.edit_note_rounded : Icons.add_circle_outline_rounded,
            color: AppTheme.primaryGreen,
            size: 24,
          ),
          const SizedBox(width: 8),
          Text(
            isEditing ? 'Ubah Harga & Menu' : 'Tambah Menu Baru',
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Pilih Gambar Jus (Bawaan atau Upload Foto Sendiri)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Foto Minuman',
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                ),
                InkWell(
                  onTap: _isPickingImage ? null : _pickCustomImage,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFF86EFAC)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _isPickingImage ? Icons.hourglass_top_rounded : Icons.add_a_photo_rounded,
                          size: 14,
                          color: AppTheme.primaryGreen,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _isPickingImage ? 'Memuat...' : 'Pilih Foto Sendiri',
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
            if (MenuImage.isCustomDataUri(_selectedImage)) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.primaryGreen, width: 1.5),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: MenuImage(
                        imageSource: _selectedImage,
                        fallbackEmoji: _selectedEmoji,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Foto sendiri terpilih',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF166534),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _pickCustomImage,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: Size.zero,
                      ),
                      child: const Text('Ganti', style: TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 8),
            SizedBox(
              height: 56,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _availableImages.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, idx) {
                  final img = _availableImages[idx];
                  final isSelected = _selectedImage == img['path'];
                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedImage = img['path'];
                        _selectedEmoji = img['emoji']!;
                      });
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFDCFCE7) : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? AppTheme.primaryGreen : const Color(0xFFE2E8F0),
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        img['path']!,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Center(
                          child: Text(img['emoji']!, style: const TextStyle(fontSize: 24)),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // 2. Nama Menu
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Jus / Minuman',
                hintText: 'Misal: Jus Naga Spesial',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 12),

            // 3. Harga Jual (Rupiah)
            TextField(
              controller: _priceCtrl,
              decoration: const InputDecoration(
                labelText: 'Harga Jual per Cup',
                prefixText: 'Rp ',
                hintText: '15000',
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),

            // 4. Kategori dengan tombol tambah kategori
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kategori',
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                ),
                InkWell(
                  onTap: () => _promptNewCategory(context),
                  child: Row(
                    children: [
                      const Icon(Icons.add_rounded, size: 14, color: AppTheme.primaryGreen),
                      const SizedBox(width: 2),
                      Text(
                        '+ Kategori Baru',
                        style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.primaryGreen),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: selectableCategories.map((cat) {
                final isSelected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(cat),
                  selected: isSelected,
                  onSelected: (val) {
                    if (val) setState(() => _selectedCategory = cat);
                  },
                  selectedColor: AppTheme.primaryGreen,
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF475569),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      actions: [
        if (isEditing)
          TextButton.icon(
            onPressed: _confirmDelete,
            icon: const Icon(Icons.delete_outline_rounded, size: 18),
            label: const Text('Hapus'),
            style: TextButton.styleFrom(foregroundColor: const Color(0xFFDC2626)),
          ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _save,
          style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryGreen),
          child: Text(isEditing ? 'Simpan Perubahan' : 'Tambah Menu'),
        ),
      ],
    );
  }

  Future<void> _confirmDelete() async {
    final existing = widget.existing;
    if (existing == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Hapus "${existing.name}"?',
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Menu "${existing.name}" akan dihapus dari daftar. '
          'Riwayat transaksi lama tetap aman dan tidak berubah.',
          style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF475569)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: const Color(0xFFDC2626)),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final menuProv = context.read<MenuProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final ok = await menuProv.deleteMenu(existing);
    if (!mounted) return;

    if (ok) {
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text('Menu "${existing.name}" berhasil dihapus.'),
          backgroundColor: const Color(0xFFDC2626),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('Gagal menghapus menu.'),
          backgroundColor: Color(0xFFDC2626),
        ),
      );
    }
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    final price = int.tryParse(_priceCtrl.text.trim()) ?? 0;

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama menu tidak boleh kosong!')),
      );
      return;
    }

    if (price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harga harus lebih dari 0!')),
      );
      return;
    }

    final menuProv = context.read<MenuProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    if (widget.existing != null) {
      await menuProv.updateMenu(
        widget.existing!.copyWith(
          name: name,
          price: price,
          emoji: _selectedEmoji,
          imageAsset: _selectedImage,
          category: _selectedCategory,
        ),
      );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text('Harga & menu "$name" berhasil diperbarui!'),
          backgroundColor: AppTheme.primaryGreen,
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      await menuProv.addMenu(
        JuiceMenu(
          name: name,
          price: price,
          emoji: _selectedEmoji,
          imageAsset: _selectedImage,
          category: _selectedCategory,
          isActive: true,
        ),
      );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text('Varian baru "$name" berhasil ditambahkan!'),
          backgroundColor: AppTheme.primaryGreen,
          duration: const Duration(seconds: 2),
        ),
      );
    }

    navigator.pop();
  }
}

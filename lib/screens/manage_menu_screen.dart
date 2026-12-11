import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/currency_formatter.dart';
import '../models/juice_menu.dart';
import '../providers/menu_provider.dart';
import '../widgets/empty_state.dart';

class ManageMenuScreen extends StatefulWidget {
  const ManageMenuScreen({super.key});

  @override
  State<ManageMenuScreen> createState() => _ManageMenuScreenState();
}

class _ManageMenuScreenState extends State<ManageMenuScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MenuProvider>().loadAllMenus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Varian Jus'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openMenuDialog(context, null),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Tambah Menu', style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: AppTheme.accentOrange,
        foregroundColor: Colors.white,
      ),
      body: Consumer<MenuProvider>(
        builder: (context, menuProv, _) {
          if (menuProv.isLoading && menuProv.allMenus.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (menuProv.allMenus.isEmpty) {
            return EmptyStateWidget(
              emoji: '🍹',
              title: 'Belum Ada Menu Jus',
              description: 'Mulai dengan menambahkan menu jus baru dengan menekan tombol di bawah.',
              action: FilledButton.icon(
                icon: const Icon(Icons.add_rounded),
                label: const Text('Tambah Menu Baru'),
                onPressed: () => _openMenuDialog(context, null),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
            itemCount: menuProv.allMenus.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, idx) {
              final menu = menuProv.allMenus[idx];
              return _MenuItemTile(
                menu: menu,
                onToggleActive: () => menuProv.toggleMenuActive(menu),
                onEdit: () => _openMenuDialog(context, menu),
                onDelete: () => _confirmDeleteMenu(context, menuProv, menu),
              );
            },
          );
        },
      ),
    );
  }

  void _openMenuDialog(BuildContext context, JuiceMenu? existing) {
    showDialog(
      context: context,
      builder: (ctx) => _MenuFormDialog(existing: existing),
    );
  }

  void _confirmDeleteMenu(BuildContext context, MenuProvider menuProv, JuiceMenu menu) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Hapus ${menu.name}?', style: const TextStyle(fontWeight: FontWeight.w700)),
        content: Text(
          'Varian "${menu.name}" akan dihapus dari daftar menu. '
          'Transaksi lama yang menggunakan menu ini tetap aman dan tidak terhapus.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              menuProv.deleteMenu(menu);
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}

class _MenuItemTile extends StatelessWidget {
  final JuiceMenu menu;
  final VoidCallback onToggleActive;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _MenuItemTile({
    required this.menu,
    required this.onToggleActive,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: menu.isActive ? 1.0 : 0.6,
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: menu.isActive ? AppTheme.borderColor : const Color(0xFFE2E8F0),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              Text(menu.emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            menu.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ),
                        if (!menu.isActive) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE2E8F0),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Nonaktif',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Color(0xFF64748B)),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      CurrencyFormatter.format(menu.price),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primaryGreen,
                      ),
                    ),
                  ],
                ),
              ),

              // Switch Aktif/Nonaktif
              Switch(
                value: menu.isActive,
                onChanged: (_) => onToggleActive(),
                activeThumbColor: AppTheme.primaryGreen,
              ),

              // Edit
              IconButton(
                icon: const Icon(Icons.edit_outlined, color: Color(0xFF475569), size: 20),
                onPressed: onEdit,
                tooltip: 'Edit Menu',
              ),

              // Delete
              IconButton(
                icon: const Icon(Icons.delete_outline_rounded, color: Colors.red, size: 20),
                onPressed: onDelete,
                tooltip: 'Hapus Menu',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuFormDialog extends StatefulWidget {
  final JuiceMenu? existing;

  const _MenuFormDialog({this.existing});

  @override
  State<_MenuFormDialog> createState() => _MenuFormDialogState();
}

class _MenuFormDialogState extends State<_MenuFormDialog> {
  late TextEditingController _nameCtrl;
  late TextEditingController _priceCtrl;
  late String _selectedEmoji;

  final List<String> _emojiOptions = [
    '🥑', '🥭', '🍉', '🍊', '🍓', '🍍', '🍈', '🍏',
    '🐉', '🍋', '🍇', '🥥', '🍑', '🫐', '🍹', '🥤',
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.existing?.name ?? '');
    _priceCtrl = TextEditingController(
      text: widget.existing != null ? '${widget.existing!.price}' : '',
    );
    _selectedEmoji = widget.existing?.emoji ?? '🥤';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        isEditing ? 'Edit Varian Menu' : 'Tambah Varian Baru',
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Ikon Emoji',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF64748B)),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _emojiOptions.map((e) {
                final isSelected = _selectedEmoji == e;
                return InkWell(
                  onTap: () => setState(() => _selectedEmoji = e),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isSelected ? AppTheme.primaryGreen.withValues(alpha: 0.15) : AppTheme.normalBg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? AppTheme.primaryGreen : AppTheme.borderColor,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(e, style: const TextStyle(fontSize: 22)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Menu Jus',
                hintText: 'Misal: Jus Sirsak Spesial',
              ),
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _priceCtrl,
              decoration: const InputDecoration(
                labelText: 'Harga per Cup',
                prefixText: 'Rp ',
              ),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _saveMenu,
          style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryGreen),
          child: Text(isEditing ? 'Simpan' : 'Tambahkan'),
        ),
      ],
    );
  }

  void _saveMenu() {
    final name = _nameCtrl.text.trim();
    final price = int.tryParse(_priceCtrl.text.trim()) ?? 0;

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama menu jus tidak boleh kosong!')),
      );
      return;
    }

    if (price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harga per cup harus lebih dari 0!')),
      );
      return;
    }

    final menuProv = context.read<MenuProvider>();

    if (widget.existing != null) {
      menuProv.updateMenu(
        widget.existing!.copyWith(
          name: name,
          price: price,
          emoji: _selectedEmoji,
        ),
      );
    } else {
      menuProv.addMenu(
        JuiceMenu(
          name: name,
          price: price,
          emoji: _selectedEmoji,
          isActive: true,
        ),
      );
    }

    Navigator.pop(context);
  }
}

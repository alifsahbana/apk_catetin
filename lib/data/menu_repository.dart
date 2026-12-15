import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_database.dart';
import '../data/database_helper.dart';
import '../models/juice_menu.dart';

/// MenuRepository menangani semua operasi CRUD untuk tabel [menus].
/// Mendukung SQLite native untuk Android APK dan in-memory fallback untuk Web.
class MenuRepository {
  final DatabaseHelper _db;

  MenuRepository({DatabaseHelper? db}) : _db = db ?? DatabaseHelper();

  // ── Web In-Memory Storage ─────────────────────────────────────────────────
  static final List<JuiceMenu> _webMenus = [
    // 1. Kategori: Jus Buah
    const JuiceMenu(id: 1, name: 'Jus Melon', emoji: '🍈', price: 10000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_melon.png'),
    const JuiceMenu(id: 2, name: 'Jus Alpukat', emoji: '🥑', price: 12000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_alpukat.png'),
    const JuiceMenu(id: 3, name: 'Jus Wortel', emoji: '🥕', price: 10000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_wortel.png'),
    const JuiceMenu(id: 4, name: 'Jus Nanas', emoji: '🍍', price: 10000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_nanas.png'),
    const JuiceMenu(id: 5, name: 'Jus Tomat', emoji: '🍅', price: 10000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_tomat.png'),
    const JuiceMenu(id: 6, name: 'Jus Jeruk', emoji: '🍊', price: 10000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_jeruk.png'),
    const JuiceMenu(id: 7, name: 'Jus Buah Naga', emoji: '🍓', price: 12000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_strawberry.png'),

    // 2. Kategori: Pop Ice
    const JuiceMenu(id: 8, name: 'Pop Ice Es Doger', emoji: '🍧', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_strawberry.png'),
    const JuiceMenu(id: 9, name: 'Pop Ice Anggur', emoji: '🍇', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_semangka.png'),
    const JuiceMenu(id: 10, name: 'Pop Ice Taro', emoji: '🟣', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_strawberry.png'),
    const JuiceMenu(id: 11, name: 'Pop Ice Vanilla Blue', emoji: '🧊', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/orange_squash.png'),
    const JuiceMenu(id: 12, name: 'Pop Ice Avocado', emoji: '🥑', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_alpukat.png'),
    const JuiceMenu(id: 13, name: 'Pop Ice Permen Karet', emoji: '🍬', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_strawberry.png'),
    const JuiceMenu(id: 14, name: 'Pop Ice Durian', emoji: '🥭', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_mangga.png'),
    const JuiceMenu(id: 15, name: 'Pop Ice Strawberry', emoji: '🍓', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_strawberry.png'),
    const JuiceMenu(id: 16, name: 'Pop Ice Mangga', emoji: '🥭', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_mangga.png'),
    const JuiceMenu(id: 17, name: 'Pop Ice Coklat', emoji: '🍫', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 18, name: 'Pop Ice Lychee', emoji: '🍈', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_melon.png'),
    const JuiceMenu(id: 19, name: 'Pop Ice Melon', emoji: '🍈', price: 5000, isActive: true, category: 'Pop Ice', imageAsset: 'assets/images/jus_melon.png'),

    // 3. Kategori: Coklat
    const JuiceMenu(id: 20, name: 'Milo', emoji: '🍫', price: 7000, isActive: true, category: 'Coklat', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 21, name: 'Beng-Beng', emoji: '🍪', price: 6000, isActive: true, category: 'Coklat', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 22, name: 'Chocolatos Coklat', emoji: '🧋', price: 6000, isActive: true, category: 'Coklat', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 23, name: 'Chocolatos Matcha', emoji: '🍵', price: 6000, isActive: true, category: 'Coklat', imageAsset: 'assets/images/jus_alpukat.png'),

    // 4. Kategori: Kopi
    const JuiceMenu(id: 24, name: 'Good Day', emoji: '☕', price: 5000, isActive: true, category: 'Kopi', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 25, name: 'Cappuccino', emoji: '☕', price: 6000, isActive: true, category: 'Kopi', imageAsset: 'assets/images/es_kopi_susu.png'),
    const JuiceMenu(id: 26, name: 'Kapal Api', emoji: '☕', price: 4000, isActive: true, category: 'Kopi', imageAsset: 'assets/images/kopi_hitam.png'),
    const JuiceMenu(id: 27, name: 'Top Coffee', emoji: '☕', price: 4000, isActive: true, category: 'Kopi', imageAsset: 'assets/images/es_kopi_susu.png'),
  ];
  static int _webNextMenuId = 28;
  static Future<void>? _webLoadFuture;
  static const String _webMenusKey = 'catetin_web_menus_v1';

  Future<void> _ensureWebLoaded() {
    if (!kIsWeb) return Future.value();
    return _webLoadFuture ??= _loadWebMenusFromPrefs();
  }

  Future<void> _loadWebMenusFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_webMenusKey);
      if (raw != null && raw.isNotEmpty) {
        final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
        // Peta pembaruan gambar bawaan tanpa mengubah menu/harga/foto unggahan pengguna
        const upgradedAssets = <String, String>{
          'Jus Nanas': 'assets/images/jus_nanas.png',
          'Jus Tomat': 'assets/images/jus_tomat.png',
          'Kapal Api': 'assets/images/kopi_hitam.png',
        };
        bool didUpgrade = false;
        _webMenus
          ..clear()
          ..addAll(decoded.map((e) {
            final m = e as Map<String, dynamic>;
            final name = m['name'] as String;
            String? img = m['imageAsset'] as String?;
            final upgraded = upgradedAssets[name];
            if (upgraded != null &&
                (img == null || (img.startsWith('assets/images/') && img != upgraded))) {
              img = upgraded;
              didUpgrade = true;
            }
            return JuiceMenu(
              id: m['id'] as int?,
              name: name,
              emoji: m['emoji'] as String? ?? '🥤',
              price: m['price'] as int,
              isActive: m['isActive'] as bool? ?? true,
              category: m['category'] as String? ?? 'Jus Buah',
              imageAsset: img,
            );
          }));
        final maxId = _webMenus.fold<int>(0, (prev, m) => (m.id ?? 0) > prev ? m.id! : prev);
        _webNextMenuId = maxId + 1;
        if (didUpgrade) {
          await _saveWebMenus();
        }
      }
    } catch (e) {
      debugPrint('[MenuRepository] _ensureWebLoaded error: $e');
    }
  }

  Future<void> _saveWebMenus() async {
    if (!kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_webMenus
          .map((m) => {
                'id': m.id,
                'name': m.name,
                'emoji': m.emoji,
                'price': m.price,
                'isActive': m.isActive,
                'category': m.category,
                'imageAsset': m.imageAsset,
              })
          .toList());
      await prefs.setString(_webMenusKey, encoded);
    } catch (e) {
      debugPrint('[MenuRepository] _saveWebMenus error: $e');
    }
  }

  // ── Baca ──────────────────────────────────────────────────────────────────

  /// Ambil semua menu yang aktif (untuk katalog).
  Future<List<JuiceMenu>> getActiveMenus() async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final active = _webMenus.where((m) => m.isActive).toList();
      active.sort((a, b) => a.name.compareTo(b.name));
      return List.unmodifiable(active);
    }

    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableMenus,
      where: '${AppDatabase.colMenuIsActive} = ?',
      whereArgs: [1],
      orderBy: AppDatabase.colMenuName,
    );
    return rows.map(JuiceMenu.fromMap).toList();
  }

  /// Ambil semua menu termasuk yang nonaktif (untuk halaman Kelola Menu).
  Future<List<JuiceMenu>> getAllMenus() async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      return List.unmodifiable(_webMenus);
    }

    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableMenus,
      orderBy: '${AppDatabase.colMenuIsActive} DESC, ${AppDatabase.colMenuName} ASC',
    );
    return rows.map(JuiceMenu.fromMap).toList();
  }

  /// Ambil menu berdasarkan ID.
  Future<JuiceMenu?> getMenuById(int id) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final matches = _webMenus.where((m) => m.id == id);
      return matches.isNotEmpty ? matches.first : null;
    }

    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableMenus,
      where: '${AppDatabase.colMenuId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return JuiceMenu.fromMap(rows.first);
  }

  // ── Tulis ─────────────────────────────────────────────────────────────────

  /// Tambah menu baru. Mengembalikan ID yang digenerate.
  Future<int> insertMenu(JuiceMenu menu) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final newId = _webNextMenuId++;
      _webMenus.add(menu.copyWith(id: newId));
      await _saveWebMenus();
      return newId;
    }

    final db = await _db.database;
    return db.insert(AppDatabase.tableMenus, menu.toMap());
  }

  /// Update menu (nama, harga, emoji, imageAsset).
  Future<int> updateMenu(JuiceMenu menu) async {
    assert(menu.id != null, 'ID menu harus ada sebelum di-update');

    if (kIsWeb) {
      await _ensureWebLoaded();
      final idx = _webMenus.indexWhere((m) => m.id == menu.id);
      if (idx != -1) {
        _webMenus[idx] = menu;
      }
      await _saveWebMenus();
      return 1;
    }

    final db = await _db.database;
    return db.update(
      AppDatabase.tableMenus,
      menu.toMap(),
      where: '${AppDatabase.colMenuId} = ?',
      whereArgs: [menu.id],
    );
  }

  /// Toggle aktif/nonaktif menu.
  Future<void> setMenuActive(int id, {required bool isActive}) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final idx = _webMenus.indexWhere((m) => m.id == id);
      if (idx != -1) {
        _webMenus[idx] = _webMenus[idx].copyWith(isActive: isActive);
      }
      await _saveWebMenus();
      return;
    }

    final db = await _db.database;
    await db.update(
      AppDatabase.tableMenus,
      {AppDatabase.colMenuIsActive: isActive ? 1 : 0},
      where: '${AppDatabase.colMenuId} = ?',
      whereArgs: [id],
    );
  }

  /// Hapus menu permanen.
  Future<int> deleteMenu(int id) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      _webMenus.removeWhere((m) => m.id == id);
      await _saveWebMenus();
      return 1;
    }

    final db = await _db.database;
    return db.delete(
      AppDatabase.tableMenus,
      where: '${AppDatabase.colMenuId} = ?',
      whereArgs: [id],
    );
  }
}

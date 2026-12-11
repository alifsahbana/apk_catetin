import 'package:flutter/foundation.dart' show kIsWeb;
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
    const JuiceMenu(id: 1, name: 'Jus Alpukat', emoji: '🥑', price: 15000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_alpukat.png'),
    const JuiceMenu(id: 2, name: 'Jus Mangga', emoji: '🥭', price: 15000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_mangga.png'),
    const JuiceMenu(id: 3, name: 'Jus Jeruk', emoji: '🍊', price: 14000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_jeruk.png'),
    const JuiceMenu(id: 4, name: 'Jus Strawberry', emoji: '🍓', price: 15000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_strawberry.png'),
    const JuiceMenu(id: 5, name: 'Jus Semangka', emoji: '🍉', price: 14000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_semangka.png'),
    const JuiceMenu(id: 6, name: 'Es Teh Manis', emoji: '🍵', price: 5000, isActive: true, category: 'Es Teh', imageAsset: 'assets/images/es_teh.png'),
    const JuiceMenu(id: 7, name: 'Jus Melon', emoji: '🍈', price: 12000, isActive: true, category: 'Jus Buah', imageAsset: 'assets/images/jus_melon.png'),
    const JuiceMenu(id: 8, name: 'Orange Squash', emoji: '🍹', price: 12000, isActive: true, category: 'Squash', imageAsset: 'assets/images/orange_squash.png'),
  ];
  static int _webNextMenuId = 9;

  // ── Baca ──────────────────────────────────────────────────────────────────

  /// Ambil semua menu yang aktif (untuk katalog).
  Future<List<JuiceMenu>> getActiveMenus() async {
    if (kIsWeb) {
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
      final newId = _webNextMenuId++;
      _webMenus.add(menu.copyWith(id: newId));
      return newId;
    }

    final db = await _db.database;
    return db.insert(AppDatabase.tableMenus, menu.toMap());
  }

  /// Update menu (nama, harga, emoji, imageAsset).
  Future<int> updateMenu(JuiceMenu menu) async {
    assert(menu.id != null, 'ID menu harus ada sebelum di-update');

    if (kIsWeb) {
      final idx = _webMenus.indexWhere((m) => m.id == menu.id);
      if (idx != -1) {
        _webMenus[idx] = menu;
      }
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
      final idx = _webMenus.indexWhere((m) => m.id == id);
      if (idx != -1) {
        _webMenus[idx] = _webMenus[idx].copyWith(isActive: isActive);
      }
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
      _webMenus.removeWhere((m) => m.id == id);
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

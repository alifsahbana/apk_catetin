import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_database.dart';
import '../data/database_helper.dart';
import '../models/order_item.dart';
import '../models/order_record.dart';

/// OrderRepository menangani semua operasi database untuk pesanan.
/// Mendukung SQLite native untuk Android APK dan in-memory fallback untuk Web.
class OrderRepository {
  final DatabaseHelper _db;

  OrderRepository({DatabaseHelper? db}) : _db = db ?? DatabaseHelper();

  // ── Web Persistent Storage (localStorage via SharedPreferences) ───────────
  static final List<OrderRecord> _webOrders = [];
  static int _webNextOrderId = 1;
  static Future<void>? _webLoadFuture;
  static const String _webOrdersKey = 'catetin_web_orders_v1';

  Future<void> _ensureWebLoaded() {
    if (!kIsWeb) return Future.value();
    return _webLoadFuture ??= _loadWebOrdersFromPrefs();
  }

  Future<void> _loadWebOrdersFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_webOrdersKey);
      if (raw != null && raw.isNotEmpty) {
        final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
        _webOrders
          ..clear()
          ..addAll(decoded.map((e) {
            final m = e as Map<String, dynamic>;
            final rawItems = (m['items'] as List<dynamic>? ?? []);
            final items = rawItems.map((it) {
              final im = it as Map<String, dynamic>;
              return OrderItem(
                id: im['id'] as int?,
                orderId: im['orderId'] as int?,
                menuId: im['menuId'] as int?,
                menuSnapshot: im['menuSnapshot'] as String,
                priceSnapshot: im['priceSnapshot'] as int,
                emoji: im['emoji'] as String? ?? '🥤',
                imageAsset: im['imageAsset'] as String?,
                qty: im['qty'] as int? ?? 1,
                sugar: im['sugar'] as String? ?? 'Normal',
                milk: im['milk'] as String? ?? 'Pakai Susu',
                ice: im['ice'] as String? ?? 'Normal',
                note: im['note'] as String? ?? '',
              );
            }).toList();

            return OrderRecord(
              id: m['id'] as int?,
              queueNumber: m['queueNumber'] as int? ?? 1,
              customerName: m['customerName'] as String?,
              status: (m['status'] as String?) == 'completed'
                  ? OrderStatus.completed
                  : OrderStatus.active,
              createdAt: DateTime.parse(m['createdAt'] as String),
              completedAt: m['completedAt'] != null
                  ? DateTime.parse(m['completedAt'] as String)
                  : null,
              items: items,
              totalPrice: m['totalPrice'] as int? ?? 0,
            );
          }));
        final maxId = _webOrders.fold<int>(0, (prev, o) => (o.id ?? 0) > prev ? o.id! : prev);
        _webNextOrderId = maxId + 1;
      }
    } catch (e) {
      debugPrint('[OrderRepository] _ensureWebLoaded error: $e');
    }
  }

  Future<void> _saveWebOrders() async {
    if (!kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(_webOrders
          .map((o) => {
                'id': o.id,
                'queueNumber': o.queueNumber,
                'customerName': o.customerName,
                'status': o.status == OrderStatus.completed ? 'completed' : 'active',
                'createdAt': o.createdAt.toIso8601String(),
                'completedAt': o.completedAt?.toIso8601String(),
                'totalPrice': o.totalPrice,
                'items': o.items
                    .map((it) => {
                          'id': it.id,
                          'orderId': it.orderId,
                          'menuId': it.menuId,
                          'menuSnapshot': it.menuSnapshot,
                          'priceSnapshot': it.priceSnapshot,
                          'emoji': it.emoji,
                          'imageAsset': it.imageAsset,
                          'qty': it.qty,
                          'sugar': it.sugar,
                          'milk': it.milk,
                          'ice': it.ice,
                          'note': it.note,
                        })
                    .toList(),
              })
          .toList());
      await prefs.setString(_webOrdersKey, encoded);
    } catch (e) {
      debugPrint('[OrderRepository] _saveWebOrders error: $e');
    }
  }

  // ── Helper Internal ───────────────────────────────────────────────────────

  Future<List<OrderItem>> _getItemsForOrder(int orderId) async {
    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableOrderItems,
      where: '${AppDatabase.colItemOrderId} = ?',
      whereArgs: [orderId],
      orderBy: AppDatabase.colItemId,
    );
    return rows.map(OrderItem.fromMap).toList();
  }

  Future<OrderRecord> _rowToRecord(Map<String, dynamic> row) async {
    final orderId = row[AppDatabase.colOrderId] as int;
    final items = await _getItemsForOrder(orderId);
    return OrderRecord.fromMap(row, items);
  }

  // ── Baca ──────────────────────────────────────────────────────────────────

  /// Ambil semua pesanan aktif (antrean).
  Future<List<OrderRecord>> getActiveOrders() async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final active = _webOrders.where((o) => o.isActive).toList();
      active.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      return List.unmodifiable(active);
    }

    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableOrders,
      where: '${AppDatabase.colOrderStatus} = ?',
      whereArgs: [AppDatabase.statusActive],
      orderBy: '${AppDatabase.colOrderCreatedAt} ASC',
    );
    return Future.wait(rows.map(_rowToRecord));
  }

  /// Ambil semua pesanan selesai (riwayat).
  Future<List<OrderRecord>> getCompletedOrders() async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final completed = _webOrders.where((o) => o.isCompleted).toList();
      completed.sort((a, b) {
        final aTime = a.completedAt ?? a.createdAt;
        final bTime = b.completedAt ?? b.createdAt;
        return bTime.compareTo(aTime);
      });
      return List.unmodifiable(completed);
    }

    final db = await _db.database;
    final rows = await db.query(
      AppDatabase.tableOrders,
      where: '${AppDatabase.colOrderStatus} = ?',
      whereArgs: [AppDatabase.statusCompleted],
      orderBy: '${AppDatabase.colOrderCompletedAt} DESC',
    );
    return Future.wait(rows.map(_rowToRecord));
  }

  /// Ambil pesanan selesai berdasarkan tanggal.
  Future<List<OrderRecord>> getCompletedOrdersByDate(DateTime date) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final completed = _webOrders.where((o) {
        if (!o.isCompleted) return false;
        final d = o.completedAt ?? o.createdAt;
        return d.year == date.year && d.month == date.month && d.day == date.day;
      }).toList();
      completed.sort((a, b) {
        final aTime = a.completedAt ?? a.createdAt;
        final bTime = b.completedAt ?? b.createdAt;
        return bTime.compareTo(aTime);
      });
      return List.unmodifiable(completed);
    }

    final db = await _db.database;
    final dateStr = '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    final rows = await db.query(
      AppDatabase.tableOrders,
      where:
          '${AppDatabase.colOrderStatus} = ? AND ${AppDatabase.colOrderCompletedAt} LIKE ?',
      whereArgs: [AppDatabase.statusCompleted, '$dateStr%'],
      orderBy: '${AppDatabase.colOrderCompletedAt} DESC',
    );
    return Future.wait(rows.map(_rowToRecord));
  }

  /// Hitung nomor antrean berikutnya untuk hari ini.
  Future<int> nextQueueNumberForToday() async {
    final today = DateTime.now();

    if (kIsWeb) {
      await _ensureWebLoaded();
      final todayOrders = _webOrders.where((o) =>
          o.createdAt.year == today.year &&
          o.createdAt.month == today.month &&
          o.createdAt.day == today.day);
      if (todayOrders.isEmpty) return 1;
      final maxQ = todayOrders.map((o) => o.queueNumber).reduce((a, b) => a > b ? a : b);
      return maxQ + 1;
    }

    final db = await _db.database;
    final dateStr = '${today.year.toString().padLeft(4, '0')}-'
        '${today.month.toString().padLeft(2, '0')}-'
        '${today.day.toString().padLeft(2, '0')}';
    final result = await db.rawQuery(
      'SELECT MAX(${AppDatabase.colOrderQueueNumber}) as max_queue '
      'FROM ${AppDatabase.tableOrders} '
      'WHERE ${AppDatabase.colOrderCreatedAt} LIKE ?',
      ['$dateStr%'],
    );
    final maxQueue = result.first['max_queue'] as int?;
    return (maxQueue ?? 0) + 1;
  }

  // ── Tulis ─────────────────────────────────────────────────────────────────

  /// Simpan pesanan baru + semua item.
  Future<OrderRecord> insertOrder({
    required List<OrderItem> items,
    String? customerName,
  }) async {
    final now = DateTime.now();
    final queueNumber = await nextQueueNumberForToday();
    final totalPrice = items.fold<int>(0, (sum, item) => sum + item.subtotal);

    if (kIsWeb) {
      final orderId = _webNextOrderId++;
      final savedItems = items
          .map((i) => i.copyWith(orderId: orderId, id: _webNextOrderId++))
          .toList();

      final record = OrderRecord(
        id: orderId,
        queueNumber: queueNumber,
        customerName: (customerName != null && customerName.isNotEmpty) ? customerName : null,
        status: OrderStatus.active,
        createdAt: now,
        items: savedItems,
        totalPrice: totalPrice,
      );
      _webOrders.add(record);
      await _saveWebOrders();
      return record;
    }

    final db = await _db.database;
    late int orderId;

    await db.transaction((txn) async {
      orderId = await txn.insert(AppDatabase.tableOrders, {
        AppDatabase.colOrderQueueNumber: queueNumber,
        AppDatabase.colOrderCustomerName:
            (customerName != null && customerName.isNotEmpty) ? customerName : null,
        AppDatabase.colOrderStatus: AppDatabase.statusActive,
        AppDatabase.colOrderCreatedAt: now.toIso8601String(),
        AppDatabase.colOrderCompletedAt: null,
        AppDatabase.colOrderTotalPrice: totalPrice,
      });

      for (final item in items) {
        await txn.insert(AppDatabase.tableOrderItems, {
          AppDatabase.colItemOrderId: orderId,
          AppDatabase.colItemMenuId: item.menuId,
          AppDatabase.colItemMenuSnapshot: item.menuSnapshot,
          AppDatabase.colItemPriceSnapshot: item.priceSnapshot,
          AppDatabase.colItemEmoji: item.emoji,
          AppDatabase.colItemQty: item.qty,
          AppDatabase.colItemSugar: item.sugar,
          AppDatabase.colItemIce: item.ice,
          AppDatabase.colItemNote: item.note.isEmpty ? null : item.note,
        });
      }
    });

    final savedItems = await _getItemsForOrder(orderId);
    return OrderRecord(
      id: orderId,
      queueNumber: queueNumber,
      customerName: (customerName != null && customerName.isNotEmpty) ? customerName : null,
      status: OrderStatus.active,
      createdAt: now,
      items: savedItems,
      totalPrice: totalPrice,
    );
  }

  /// Tandai pesanan sebagai selesai.
  Future<void> completeOrder(int orderId) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      final idx = _webOrders.indexWhere((o) => o.id == orderId);
      if (idx != -1) {
        _webOrders[idx] = _webOrders[idx].copyWith(
          status: OrderStatus.completed,
          completedAt: DateTime.now(),
        );
      }
      await _saveWebOrders();
      return;
    }

    final db = await _db.database;
    await db.update(
      AppDatabase.tableOrders,
      {
        AppDatabase.colOrderStatus: AppDatabase.statusCompleted,
        AppDatabase.colOrderCompletedAt: DateTime.now().toIso8601String(),
      },
      where: '${AppDatabase.colOrderId} = ?',
      whereArgs: [orderId],
    );
  }

  /// Hapus pesanan dari riwayat.
  Future<void> deleteOrder(int orderId) async {
    if (kIsWeb) {
      await _ensureWebLoaded();
      _webOrders.removeWhere((o) => o.id == orderId);
      await _saveWebOrders();
      return;
    }

    final db = await _db.database;
    await db.delete(
      AppDatabase.tableOrders,
      where: '${AppDatabase.colOrderId} = ?',
      whereArgs: [orderId],
    );
  }

  // ── Ringkasan ─────────────────────────────────────────────────────────────

  /// Hitung total omset berdasarkan tanggal selesai.
  Future<int> getTotalRevenueByDate(DateTime date) async {
    if (kIsWeb) {
      final orders = await getCompletedOrdersByDate(date);
      return orders.fold<int>(0, (sum, o) => sum + o.totalPrice);
    }

    final db = await _db.database;
    final dateStr = '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    final result = await db.rawQuery(
      'SELECT COALESCE(SUM(${AppDatabase.colOrderTotalPrice}), 0) as total '
      'FROM ${AppDatabase.tableOrders} '
      'WHERE ${AppDatabase.colOrderStatus} = ? '
      'AND ${AppDatabase.colOrderCompletedAt} LIKE ?',
      [AppDatabase.statusCompleted, '$dateStr%'],
    );
    return result.first['total'] as int? ?? 0;
  }

  /// Hitung total cup terjual berdasarkan tanggal selesai.
  Future<int> getTotalCupsByDate(DateTime date) async {
    if (kIsWeb) {
      final orders = await getCompletedOrdersByDate(date);
      return orders.fold<int>(0, (sum, o) => sum + o.totalCups);
    }

    final db = await _db.database;
    final dateStr = '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    final result = await db.rawQuery(
      'SELECT COALESCE(SUM(oi.${AppDatabase.colItemQty}), 0) as total '
      'FROM ${AppDatabase.tableOrderItems} oi '
      'INNER JOIN ${AppDatabase.tableOrders} o ON oi.${AppDatabase.colItemOrderId} = o.${AppDatabase.colOrderId} '
      'WHERE o.${AppDatabase.colOrderStatus} = ? '
      'AND o.${AppDatabase.colOrderCompletedAt} LIKE ?',
      [AppDatabase.statusCompleted, '$dateStr%'],
    );
    return result.first['total'] as int? ?? 0;
  }
}

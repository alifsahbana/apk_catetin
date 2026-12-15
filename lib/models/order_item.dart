import '../core/app_database.dart';

/// Model item di dalam keranjang atau pesanan.
///
/// [id] — INTEGER PRIMARY KEY dari SQLite (null saat masih di keranjang).
/// [orderId] — referensi ke orders.id (null saat masih di keranjang).
/// [menuId] — referensi ke menus.id (nullable — menu boleh dihapus nanti).
/// [menuSnapshot] — nama menu saat transaksi (tidak berubah walau menu diedit).
/// [priceSnapshot] — harga satuan saat transaksi.
/// [isPrepared] — status centang di layar Antrean (tidak disimpan ke DB).
class OrderItem {
  final int? id;
  final int? orderId;
  final int? menuId;
  final String menuSnapshot;
  final int priceSnapshot;
  final String emoji;
  final String? imageAsset;
  int qty;
  String sugar;   // 'Normal' | 'Sedikit' | 'Tanpa'
  String milk;    // 'Pakai Susu' | 'Tanpa Susu'
  String ice;     // 'Normal' | 'Sedikit' | 'Tanpa'
  String note;
  bool isPrepared;

  OrderItem({
    this.id,
    this.orderId,
    this.menuId,
    required this.menuSnapshot,
    required this.priceSnapshot,
    this.emoji = '🥤',
    this.imageAsset,
    this.qty = 1,
    this.sugar = 'Normal',
    this.milk = 'Pakai Susu',
    this.ice = 'Normal',
    this.note = '',
    this.isPrepared = false,
  });

  int get subtotal => priceSnapshot * qty;

  bool get hasSpecialRequest =>
      sugar == 'Tanpa' || sugar == 'Tanpa Gula' || sugar == 'Sedikit' || sugar == 'Sedikit Gula' ||
      milk == 'Tanpa Susu' ||
      ice == 'Tanpa' || ice == 'Tanpa Es' || ice == 'Sedikit' || ice == 'Sedikit Es' || note.isNotEmpty;

  bool get isNoSugar => sugar == 'Tanpa' || sugar == 'Tanpa Gula';
  bool get isLessSugar => sugar == 'Sedikit' || sugar == 'Sedikit Gula';
  bool get isNoMilk => milk == 'Tanpa Susu';
  bool get isNoIce => ice == 'Tanpa' || ice == 'Tanpa Es';
  bool get isLessIce => ice == 'Sedikit' || ice == 'Sedikit Es';

  OrderItem copyWith({
    int? id,
    int? orderId,
    int? menuId,
    String? menuSnapshot,
    int? priceSnapshot,
    String? emoji,
    String? imageAsset,
    int? qty,
    String? sugar,
    String? milk,
    String? ice,
    String? note,
    bool? isPrepared,
  }) {
    return OrderItem(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      menuId: menuId ?? this.menuId,
      menuSnapshot: menuSnapshot ?? this.menuSnapshot,
      priceSnapshot: priceSnapshot ?? this.priceSnapshot,
      emoji: emoji ?? this.emoji,
      imageAsset: imageAsset ?? this.imageAsset,
      qty: qty ?? this.qty,
      sugar: sugar ?? this.sugar,
      milk: milk ?? this.milk,
      ice: ice ?? this.ice,
      note: note ?? this.note,
      isPrepared: isPrepared ?? this.isPrepared,
    );
  }

  /// Konversi ke Map untuk disimpan ke SQLite.
  Map<String, dynamic> toMap() {
    return {
      if (id != null) AppDatabase.colItemId: id,
      AppDatabase.colItemOrderId: orderId,
      AppDatabase.colItemMenuId: menuId,
      AppDatabase.colItemMenuSnapshot: menuSnapshot,
      AppDatabase.colItemPriceSnapshot: priceSnapshot,
      AppDatabase.colItemEmoji: emoji,
      AppDatabase.colItemQty: qty,
      AppDatabase.colItemSugar: sugar,
      AppDatabase.colItemIce: ice,
      AppDatabase.colItemNote: note.isEmpty ? null : note,
    };
  }

  /// Buat OrderItem dari baris SQLite.
  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      id: map[AppDatabase.colItemId] as int?,
      orderId: map[AppDatabase.colItemOrderId] as int?,
      menuId: map[AppDatabase.colItemMenuId] as int?,
      menuSnapshot: map[AppDatabase.colItemMenuSnapshot] as String,
      priceSnapshot: map[AppDatabase.colItemPriceSnapshot] as int,
      emoji: map[AppDatabase.colItemEmoji] as String? ?? '🥤',
      qty: map[AppDatabase.colItemQty] as int? ?? 1,
      sugar: map[AppDatabase.colItemSugar] as String? ?? 'Gula Normal',
      milk: map['milk'] as String? ?? 'Pakai Susu',
      ice: map[AppDatabase.colItemIce] as String? ?? 'Es Normal',
      note: map[AppDatabase.colItemNote] as String? ?? '',
    );
  }

  @override
  String toString() =>
      'OrderItem($menuSnapshot x$qty, $sugar, $ice${note.isNotEmpty ? ", $note" : ""})';
}

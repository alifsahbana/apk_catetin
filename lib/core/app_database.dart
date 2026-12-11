/// Konstanta nama tabel dan kolom untuk seluruh database Catetin.
/// Gunakan konstanta ini di semua Repository agar tidak ada typo.
class AppDatabase {
  // ── Nama database ────────────────────────────────────────────────────────
  static const String dbName = 'catetin.db';
  static const int dbVersion = 1;

  // ── Tabel menus ──────────────────────────────────────────────────────────
  static const String tableMenus = 'menus';
  static const String colMenuId = 'id';
  static const String colMenuName = 'name';
  static const String colMenuEmoji = 'emoji';
  static const String colMenuPrice = 'price';
  static const String colMenuIsActive = 'is_active';
  static const String colMenuImageAsset = 'image_asset';

  // ── Tabel orders ─────────────────────────────────────────────────────────
  static const String tableOrders = 'orders';
  static const String colOrderId = 'id';
  static const String colOrderQueueNumber = 'queue_number';
  static const String colOrderCustomerName = 'customer_name';
  static const String colOrderStatus = 'status'; // 'active' | 'completed'
  static const String colOrderCreatedAt = 'created_at';
  static const String colOrderCompletedAt = 'completed_at';
  static const String colOrderTotalPrice = 'total_price';

  // ── Tabel order_items ─────────────────────────────────────────────────────
  static const String tableOrderItems = 'order_items';
  static const String colItemId = 'id';
  static const String colItemOrderId = 'order_id';
  static const String colItemMenuId = 'menu_id';
  static const String colItemMenuSnapshot = 'menu_snapshot'; // nama saat transaksi
  static const String colItemPriceSnapshot = 'price_snapshot'; // harga saat transaksi
  static const String colItemEmoji = 'emoji';
  static const String colItemQty = 'qty';
  static const String colItemSugar = 'sugar';
  static const String colItemIce = 'ice';
  static const String colItemNote = 'note';

  // ── Status pesanan ────────────────────────────────────────────────────────
  static const String statusActive = 'active';
  static const String statusCompleted = 'completed';
}


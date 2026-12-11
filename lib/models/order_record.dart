import '../core/app_database.dart';
import 'order_item.dart';

/// Status pesanan.
enum OrderStatus { active, completed }

/// Model pesanan lengkap.
///
/// [id] — INTEGER PRIMARY KEY dari SQLite.
/// [queueNumber] — nomor antrean, reset per hari.
/// [customerName] — nama pelanggan (opsional).
/// [items] — daftar item pesanan (di-load terpisah dari DB).
/// [totalPrice] — cache total harga (konsisten dengan sum of items).
class OrderRecord {
  final int? id;
  final int queueNumber;
  final String? customerName;
  OrderStatus status;
  final DateTime createdAt;
  DateTime? completedAt;
  final List<OrderItem> items;
  final int totalPrice;

  OrderRecord({
    this.id,
    required this.queueNumber,
    this.customerName,
    this.status = OrderStatus.active,
    required this.createdAt,
    this.completedAt,
    required this.items,
    required this.totalPrice,
  });

  int get totalCups => items.fold(0, (sum, item) => sum + item.qty);

  String get displayName =>
      (customerName != null && customerName!.isNotEmpty)
          ? customerName!
          : 'Antrean #$queueNumber';

  bool get isActive => status == OrderStatus.active;
  bool get isCompleted => status == OrderStatus.completed;

  /// Buat OrderRecord dari baris SQLite (tanpa items — load items terpisah).
  factory OrderRecord.fromMap(Map<String, dynamic> map, List<OrderItem> items) {
    return OrderRecord(
      id: map[AppDatabase.colOrderId] as int?,
      queueNumber: map[AppDatabase.colOrderQueueNumber] as int? ?? 0,
      customerName: map[AppDatabase.colOrderCustomerName] as String?,
      status: (map[AppDatabase.colOrderStatus] as String?) == AppDatabase.statusCompleted
          ? OrderStatus.completed
          : OrderStatus.active,
      createdAt: DateTime.parse(map[AppDatabase.colOrderCreatedAt] as String),
      completedAt: map[AppDatabase.colOrderCompletedAt] != null
          ? DateTime.parse(map[AppDatabase.colOrderCompletedAt] as String)
          : null,
      items: items,
      totalPrice: map[AppDatabase.colOrderTotalPrice] as int? ?? 0,
    );
  }

  /// Konversi ke Map untuk disimpan ke SQLite (tanpa items).
  Map<String, dynamic> toMap() {
    return {
      if (id != null) AppDatabase.colOrderId: id,
      AppDatabase.colOrderQueueNumber: queueNumber,
      AppDatabase.colOrderCustomerName: customerName,
      AppDatabase.colOrderStatus: status == OrderStatus.completed
          ? AppDatabase.statusCompleted
          : AppDatabase.statusActive,
      AppDatabase.colOrderCreatedAt: createdAt.toIso8601String(),
      AppDatabase.colOrderCompletedAt: completedAt?.toIso8601String(),
      AppDatabase.colOrderTotalPrice: totalPrice,
    };
  }

  OrderRecord copyWith({
    int? id,
    int? queueNumber,
    String? customerName,
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
    List<OrderItem>? items,
    int? totalPrice,
  }) {
    return OrderRecord(
      id: id ?? this.id,
      queueNumber: queueNumber ?? this.queueNumber,
      customerName: customerName ?? this.customerName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      items: items ?? this.items,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }

  @override
  String toString() =>
      'OrderRecord(#$queueNumber, ${items.length} items, Rp$totalPrice, $status)';
}

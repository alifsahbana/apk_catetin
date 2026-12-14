import 'package:flutter/foundation.dart';
import '../data/order_repository.dart';
import '../models/order_item.dart';
import '../models/order_record.dart';

/// OrderProvider mengelola state antrean aktif dan riwayat pesanan.
///
/// Filter riwayat:
/// - [HistoryFilter.today] — pesanan selesai hari ini
/// - [HistoryFilter.yesterday] — pesanan selesai kemarin
/// - [HistoryFilter.customDate] — pesanan selesai pada tanggal pilihan kalender
/// - [HistoryFilter.all] — semua pesanan selesai
enum HistoryFilter { today, yesterday, customDate, all }

class OrderProvider extends ChangeNotifier {
  final OrderRepository _repo;

  OrderProvider({OrderRepository? repo}) : _repo = repo ?? OrderRepository();

  List<OrderRecord> _activeOrders = [];
  List<OrderRecord> _completedOrders = [];
  HistoryFilter _historyFilter = HistoryFilter.today;
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = false;
  String? _errorMessage;

  // Ringkasan penjualan (cache, di-refresh setelah setiap completion)
  int _todayRevenue = 0;
  int _todayOrderCount = 0;
  int _todayCups = 0;

  List<OrderRecord> get activeOrders => _activeOrders;
  List<OrderRecord> get completedOrders => _completedOrders;
  HistoryFilter get historyFilter => _historyFilter;
  DateTime get selectedDate => _selectedDate;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  int get todayRevenue => _todayRevenue;
  int get todayOrderCount => _todayOrderCount;
  int get todayCups => _todayCups;

  /// Ringkasan penjualan sesuai filter tanggal/periode yang sedang dipilih.
  int get filteredRevenue =>
      _completedOrders.fold(0, (sum, o) => sum + o.totalPrice);
  int get filteredOrderCount => _completedOrders.length;
  int get filteredCups =>
      _completedOrders.fold(0, (sum, o) => sum + o.totalCups);

  bool get hasActiveOrders => _activeOrders.isNotEmpty;

  // ── Load ──────────────────────────────────────────────────────────────────

  Future<void> loadActiveOrders() async {
    _setLoading(true);
    try {
      _activeOrders = await _repo.getActiveOrders();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat antrean: $e';
      debugPrint('[OrderProvider] loadActiveOrders error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadCompletedOrders() async {
    _setLoading(true);
    try {
      final today = DateTime.now();
      final yesterday = today.subtract(const Duration(days: 1));

      switch (_historyFilter) {
        case HistoryFilter.today:
          _selectedDate = today;
          _completedOrders = await _repo.getCompletedOrdersByDate(today);
        case HistoryFilter.yesterday:
          _selectedDate = yesterday;
          _completedOrders = await _repo.getCompletedOrdersByDate(yesterday);
        case HistoryFilter.customDate:
          _completedOrders = await _repo.getCompletedOrdersByDate(_selectedDate);
        case HistoryFilter.all:
          _completedOrders = await _repo.getCompletedOrders();
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat riwayat: $e';
      debugPrint('[OrderProvider] loadCompletedOrders error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadTodaySummary() async {
    try {
      final today = DateTime.now();
      _todayRevenue = await _repo.getTotalRevenueByDate(today);
      _todayCups = await _repo.getTotalCupsByDate(today);
      _todayOrderCount = (await _repo.getCompletedOrdersByDate(today)).length;
      notifyListeners();
    } catch (e) {
      debugPrint('[OrderProvider] loadTodaySummary error: $e');
    }
  }

  Future<void> loadAll() async {
    await Future.wait([
      loadActiveOrders(),
      loadCompletedOrders(),
      loadTodaySummary(),
    ]);
  }

  // ── Aksi ─────────────────────────────────────────────────────────────────

  /// Buat pesanan baru dari keranjang.
  ///
  /// Mengembalikan [OrderRecord] yang sudah disimpan jika berhasil, atau null jika gagal.
  /// Jika gagal, TIDAK ada efek samping — pemanggil harus TIDAK mengosongkan keranjang.
  Future<OrderRecord?> submitOrder({
    required List<OrderItem> items,
    String? customerName,
  }) async {
    try {
      final order = await _repo.insertOrder(
        items: items,
        customerName: customerName,
      );
      _activeOrders = [..._activeOrders, order];
      notifyListeners();
      return order;
    } catch (e) {
      _errorMessage = 'Gagal menyimpan pesanan: $e';
      debugPrint('[OrderProvider] submitOrder error: $e');
      notifyListeners();
      return null;
    }
  }

  /// Tandai pesanan sebagai selesai (Selesai & Serahkan).
  Future<bool> completeOrder(int orderId) async {
    try {
      await _repo.completeOrder(orderId);
      // Pindahkan dari activeOrders ke completedOrders
      final completed = _activeOrders.firstWhere((o) => o.id == orderId);
      final updatedOrder = completed.copyWith(
        status: OrderStatus.completed,
        completedAt: DateTime.now(),
      );
      _activeOrders = _activeOrders.where((o) => o.id != orderId).toList();
      final now = DateTime.now();
      final matchesSelectedDate = _historyFilter == HistoryFilter.today ||
          _historyFilter == HistoryFilter.all ||
          (_historyFilter == HistoryFilter.customDate && _isSameDay(_selectedDate, now));
      if (matchesSelectedDate) {
        _completedOrders = [updatedOrder, ..._completedOrders];
      }
      // Refresh ringkasan penjualan
      await loadTodaySummary();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menyelesaikan pesanan: $e';
      debugPrint('[OrderProvider] completeOrder error: $e');
      notifyListeners();
      return false;
    }
  }

  /// Hapus pesanan dari riwayat (hanya pesanan completed).
  Future<bool> deleteOrder(int orderId) async {
    try {
      await _repo.deleteOrder(orderId);
      _completedOrders = _completedOrders.where((o) => o.id != orderId).toList();
      await loadTodaySummary();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus pesanan: $e';
      debugPrint('[OrderProvider] deleteOrder error: $e');
      notifyListeners();
      return false;
    }
  }

  // ── Filter ────────────────────────────────────────────────────────────────

  Future<void> setHistoryFilter(HistoryFilter filter) async {
    if (_historyFilter == filter && filter != HistoryFilter.customDate) return;
    _historyFilter = filter;
    final now = DateTime.now();
    if (filter == HistoryFilter.today) {
      _selectedDate = now;
    } else if (filter == HistoryFilter.yesterday) {
      _selectedDate = now.subtract(const Duration(days: 1));
    }
    await loadCompletedOrders();
  }

  Future<void> setSelectedDate(DateTime date) async {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    _selectedDate = DateTime(date.year, date.month, date.day);

    if (_isSameDay(_selectedDate, now)) {
      _historyFilter = HistoryFilter.today;
    } else if (_isSameDay(_selectedDate, yesterday)) {
      _historyFilter = HistoryFilter.yesterday;
    } else {
      _historyFilter = HistoryFilter.customDate;
    }
    await loadCompletedOrders();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  // ── Helper ────────────────────────────────────────────────────────────────

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}


import 'package:flutter/foundation.dart';
import '../models/juice_menu.dart';
import '../models/order_item.dart';

/// CartProvider mengelola keranjang pesanan yang sedang dibuat.
///
/// Keranjang bersifat in-memory — tidak disimpan ke database.
/// Data hanya disimpan ke DB setelah konfirmasi akhir melalui OrderProvider.
///
/// Aturan penting:
/// - Keranjang TIDAK dikosongkan saat navigasi ke ConfirmOrderScreen.
/// - Keranjang TIDAK dikosongkan jika penyimpanan ke DB gagal.
/// - Keranjang HANYA dikosongkan setelah konfirmasi berhasil disimpan.
class CartProvider extends ChangeNotifier {
  final List<OrderItem> _items = [];
  String _customerName = '';

  List<OrderItem> get items => List.unmodifiable(_items);
  String get customerName => _customerName;

  int get totalItems => _items.fold(0, (sum, item) => sum + item.qty);
  int get totalPrice => _items.fold(0, (sum, item) => sum + item.subtotal);
  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;
  int get itemCount => _items.length;

  // ── Tambah/Ubah/Hapus ────────────────────────────────────────────────────

  void addItem({
    required JuiceMenu menu,
    int qty = 1,
    String sugar = 'Normal',
    String milk = 'Pakai Susu',
    String ice = 'Normal',
    String note = '',
  }) {
    _items.add(OrderItem(
      menuId: menu.id,
      menuSnapshot: menu.name,
      priceSnapshot: menu.price,
      emoji: menu.emoji,
      imageAsset: menu.imageAsset,
      qty: qty,
      sugar: sugar,
      milk: milk,
      ice: ice,
      note: note,
    ));
    notifyListeners();
  }

  void updateItem(int index, OrderItem updated) {
    if (index < 0 || index >= _items.length) return;
    _items[index] = updated;
    notifyListeners();
  }

  void removeItem(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    notifyListeners();
  }

  void increaseQty(int index) {
    if (index < 0 || index >= _items.length) return;
    _items[index].qty++;
    notifyListeners();
  }

  void decreaseQty(int index) {
    if (index < 0 || index >= _items.length) return;
    if (_items[index].qty <= 1) {
      _items.removeAt(index);
    } else {
      _items[index].qty--;
    }
    notifyListeners();
  }

  // ── Customer Name ─────────────────────────────────────────────────────────

  void setCustomerName(String name) {
    _customerName = name.trim();
    notifyListeners();
  }

  // ── Clear ─────────────────────────────────────────────────────────────────

  /// Kosongkan keranjang. Hanya panggil ini setelah pesanan BERHASIL disimpan ke DB.
  void clear() {
    _items.clear();
    _customerName = '';
    notifyListeners();
  }
}


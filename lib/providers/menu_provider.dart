import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/menu_repository.dart';
import '../models/juice_menu.dart';

/// MenuProvider mengelola state daftar menu dan kategori minuman.
class MenuProvider extends ChangeNotifier {
  final MenuRepository _repo;

  MenuProvider({MenuRepository? repo}) : _repo = repo ?? MenuRepository();

  List<JuiceMenu> _activeMenus = [];
  List<JuiceMenu> _allMenus = [];
  final List<String> _categories = ['Semua', 'Jus Buah', 'Pop Ice', 'Coklat', 'Kopi'];
  static const String _categoriesKey = 'catetin_categories_v1';
  bool _categoriesLoaded = false;
  bool _isLoading = false;
  String? _errorMessage;

  List<JuiceMenu> get activeMenus => _activeMenus;
  List<JuiceMenu> get allMenus => _allMenus;
  List<String> get categories => List.unmodifiable(_categories);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // ── Kategori ─────────────────────────────────────────────────────────────

  Future<void> _loadSavedCategories() async {
    if (_categoriesLoaded) return;
    _categoriesLoaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_categoriesKey);
      if (saved != null && saved.isNotEmpty) {
        _categories
          ..clear()
          ..addAll(saved);
        if (!_categories.contains('Semua')) {
          _categories.insert(0, 'Semua');
        }
      }
    } catch (e) {
      debugPrint('[MenuProvider] _loadSavedCategories error: $e');
    }
  }

  Future<void> _saveCategories() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_categoriesKey, _categories);
    } catch (e) {
      debugPrint('[MenuProvider] _saveCategories error: $e');
    }
  }

  void addCategory(String category) {
    final trimmed = category.trim();
    if (trimmed.isNotEmpty && !_categories.any((c) => c.toLowerCase() == trimmed.toLowerCase())) {
      _categories.add(trimmed);
      _saveCategories();
      notifyListeners();
    }
  }

  void deleteCategory(String category) {
    if (category == 'Semua') return;
    _categories.removeWhere((c) => c.toLowerCase() == category.toLowerCase());
    _saveCategories();
    notifyListeners();
  }

  // ── Load ──────────────────────────────────────────────────────────────────

  Future<void> loadActiveMenus() async {
    _setLoading(true);
    try {
      await _loadSavedCategories();
      _allMenus = await _repo.getAllMenus();
      _activeMenus = _allMenus.where((m) => m.isActive).toList();
      _sortActiveMenus();
      // Sinkronkan kategori dari menu yang ada
      for (final m in _activeMenus) {
        if (!_categories.contains(m.category) && m.category.isNotEmpty) {
          _categories.add(m.category);
        }
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat menu: $e';
      debugPrint('[MenuProvider] loadActiveMenus error: $e');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAllMenus() async {
    _setLoading(true);
    try {
      _allMenus = await _repo.getAllMenus();
      for (final m in _allMenus) {
        if (!_categories.contains(m.category) && m.category.isNotEmpty) {
          _categories.add(m.category);
        }
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat menu: $e';
      debugPrint('[MenuProvider] loadAllMenus error: $e');
    } finally {
      _setLoading(false);
    }
  }

  // ── CRUD Menu ────────────────────────────────────────────────────────────

  Future<bool> addMenu(JuiceMenu menu) async {
    try {
      final id = await _repo.insertMenu(menu);
      final saved = menu.copyWith(id: id);
      _allMenus = [..._allMenus, saved];
      if (saved.isActive) {
        _activeMenus = [..._activeMenus, saved];
        _sortActiveMenus();
      }
      if (!_categories.contains(saved.category) && saved.category.isNotEmpty) {
        _categories.add(saved.category);
      }
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah menu: $e';
      debugPrint('[MenuProvider] addMenu error: $e');
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateMenu(JuiceMenu menu) async {
    try {
      await _repo.updateMenu(menu);
      if (_allMenus.isNotEmpty) {
        _allMenus = _allMenus.map((m) => m.id == menu.id ? menu : m).toList();
        _activeMenus = _allMenus.where((m) => m.isActive).toList();
      } else {
        if (menu.isActive) {
          _activeMenus = _activeMenus.map((m) => m.id == menu.id ? menu : m).toList();
        } else {
          _activeMenus = _activeMenus.where((m) => m.id != menu.id).toList();
        }
      }
      _sortActiveMenus();
      if (!_categories.contains(menu.category) && menu.category.isNotEmpty) {
        _categories.add(menu.category);
      }
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengubah menu: $e';
      debugPrint('[MenuProvider] updateMenu error: $e');
      notifyListeners();
      return false;
    }
  }

  Future<bool> toggleMenuActive(JuiceMenu menu) async {
    final newStatus = !menu.isActive;
    try {
      await _repo.setMenuActive(menu.id!, isActive: newStatus);
      final updated = menu.copyWith(isActive: newStatus);
      if (_allMenus.isNotEmpty) {
        _allMenus = _allMenus.map((m) => m.id == menu.id ? updated : m).toList();
        _activeMenus = _allMenus.where((m) => m.isActive).toList();
      } else {
        if (newStatus) {
          _activeMenus = [..._activeMenus, updated];
        } else {
          _activeMenus = _activeMenus.where((m) => m.id != menu.id).toList();
        }
      }
      _sortActiveMenus();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengubah status menu: $e';
      debugPrint('[MenuProvider] toggleMenuActive error: $e');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteMenu(JuiceMenu menu) async {
    if (menu.id == null) return false;
    try {
      await _repo.deleteMenu(menu.id!);
      _allMenus = _allMenus.where((m) => m.id != menu.id).toList();
      _activeMenus = _activeMenus.where((m) => m.id != menu.id).toList();
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menghapus menu: $e';
      debugPrint('[MenuProvider] deleteMenu error: $e');
      notifyListeners();
      return false;
    }
  }

  // ── Helper ────────────────────────────────────────────────────────────────

  void _sortActiveMenus() {
    _activeMenus.sort((a, b) => a.name.compareTo(b.name));
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

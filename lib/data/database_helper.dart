import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../core/app_database.dart';

/// DatabaseHelper menangani koneksi database SQLite.
/// Di platform native (Android, iOS, Windows Desktop), menggunakan SQLite.
class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      throw UnsupportedError('DatabaseHelper tidak digunakan di Web (menggunakan web in-memory repository)');
    }

    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final appDir = await getApplicationDocumentsDirectory();
    final dbPath = join(appDir.path, AppDatabase.dbName);

    return await openDatabase(
      dbPath,
      version: AppDatabase.dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${AppDatabase.tableMenus} (
        ${AppDatabase.colMenuId}         INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppDatabase.colMenuName}       TEXT    NOT NULL,
        ${AppDatabase.colMenuEmoji}      TEXT    NOT NULL DEFAULT '🥤',
        ${AppDatabase.colMenuPrice}      INTEGER NOT NULL DEFAULT 0,
        ${AppDatabase.colMenuIsActive}   INTEGER NOT NULL DEFAULT 1,
        ${AppDatabase.colMenuImageAsset} TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppDatabase.tableOrders} (
        ${AppDatabase.colOrderId}           INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppDatabase.colOrderQueueNumber}  INTEGER NOT NULL DEFAULT 0,
        ${AppDatabase.colOrderCustomerName} TEXT,
        ${AppDatabase.colOrderStatus}       TEXT    NOT NULL DEFAULT '${AppDatabase.statusActive}',
        ${AppDatabase.colOrderCreatedAt}    TEXT    NOT NULL,
        ${AppDatabase.colOrderCompletedAt}  TEXT,
        ${AppDatabase.colOrderTotalPrice}   INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE ${AppDatabase.tableOrderItems} (
        ${AppDatabase.colItemId}            INTEGER PRIMARY KEY AUTOINCREMENT,
        ${AppDatabase.colItemOrderId}       INTEGER NOT NULL,
        ${AppDatabase.colItemMenuId}        INTEGER,
        ${AppDatabase.colItemMenuSnapshot}  TEXT    NOT NULL,
        ${AppDatabase.colItemPriceSnapshot} INTEGER NOT NULL DEFAULT 0,
        ${AppDatabase.colItemEmoji}         TEXT    NOT NULL DEFAULT '🥤',
        ${AppDatabase.colItemQty}           INTEGER NOT NULL DEFAULT 1,
        ${AppDatabase.colItemSugar}         TEXT    NOT NULL DEFAULT 'Normal',
        ${AppDatabase.colItemIce}           TEXT    NOT NULL DEFAULT 'Normal',
        ${AppDatabase.colItemNote}          TEXT,
        FOREIGN KEY (${AppDatabase.colItemOrderId})
          REFERENCES ${AppDatabase.tableOrders}(${AppDatabase.colOrderId})
          ON DELETE CASCADE
      )
    ''');

    await _insertSeedMenus(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {}

  Future<void> _insertSeedMenus(Database db) async {
    final List<Map<String, dynamic>> seedMenus = [
      {'name': 'Jus Melon', 'emoji': '🍈', 'price': 10000, 'is_active': 1, 'image_asset': 'assets/images/jus_melon.png'},
      {'name': 'Jus Alpukat', 'emoji': '🥑', 'price': 12000, 'is_active': 1, 'image_asset': 'assets/images/jus_alpukat.png'},
      {'name': 'Jus Wortel', 'emoji': '🥕', 'price': 10000, 'is_active': 1, 'image_asset': 'assets/images/jus_wortel.png'},
      {'name': 'Jus Nanas', 'emoji': '🍍', 'price': 10000, 'is_active': 1, 'image_asset': 'assets/images/jus_mangga.png'},
      {'name': 'Jus Tomat', 'emoji': '🍅', 'price': 10000, 'is_active': 1, 'image_asset': 'assets/images/jus_semangka.png'},
      {'name': 'Jus Jeruk', 'emoji': '🍊', 'price': 10000, 'is_active': 1, 'image_asset': 'assets/images/jus_jeruk.png'},
      {'name': 'Jus Buah Naga', 'emoji': '🍓', 'price': 12000, 'is_active': 1, 'image_asset': 'assets/images/jus_strawberry.png'},
      {'name': 'Pop Ice Es Doger', 'emoji': '🍧', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_strawberry.png'},
      {'name': 'Pop Ice Anggur', 'emoji': '🍇', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_semangka.png'},
      {'name': 'Pop Ice Taro', 'emoji': '🟣', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_strawberry.png'},
      {'name': 'Pop Ice Vanilla Blue', 'emoji': '🧊', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/orange_squash.png'},
      {'name': 'Pop Ice Avocado', 'emoji': '🥑', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_alpukat.png'},
      {'name': 'Pop Ice Permen Karet', 'emoji': '🍬', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_strawberry.png'},
      {'name': 'Pop Ice Durian', 'emoji': '🥭', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_mangga.png'},
      {'name': 'Pop Ice Strawberry', 'emoji': '🍓', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_strawberry.png'},
      {'name': 'Pop Ice Mangga', 'emoji': '🥭', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_mangga.png'},
      {'name': 'Pop Ice Coklat', 'emoji': '🍫', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Pop Ice Lychee', 'emoji': '🍈', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_melon.png'},
      {'name': 'Pop Ice Melon', 'emoji': '🍈', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/jus_melon.png'},
      {'name': 'Milo', 'emoji': '🍫', 'price': 7000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Beng-Beng', 'emoji': '🍪', 'price': 6000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Chocolatos Coklat', 'emoji': '🧋', 'price': 6000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Chocolatos Matcha', 'emoji': '🍵', 'price': 6000, 'is_active': 1, 'image_asset': 'assets/images/jus_alpukat.png'},
      {'name': 'Good Day', 'emoji': '☕', 'price': 5000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Cappuccino', 'emoji': '☕', 'price': 6000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
      {'name': 'Kapal Api', 'emoji': '☕', 'price': 4000, 'is_active': 1, 'image_asset': 'assets/images/es_teh.png'},
      {'name': 'Top Coffee', 'emoji': '☕', 'price': 4000, 'is_active': 1, 'image_asset': 'assets/images/es_kopi_susu.png'},
    ];

    final batch = db.batch();
    for (final menu in seedMenus) {
      batch.insert(AppDatabase.tableMenus, menu);
    }
    await batch.commit(noResult: true);
  }

  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}

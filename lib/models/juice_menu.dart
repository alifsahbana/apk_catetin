import '../core/app_database.dart';

/// Model menu jus.
class JuiceMenu {
  final int? id;
  final String name;
  final int price;
  final String emoji;
  final bool isActive;
  final String? imageAsset;
  final String category; // 'Jus Buah', 'Squash', 'Es Teh'

  const JuiceMenu({
    this.id,
    required this.name,
    required this.price,
    this.emoji = '🥤',
    this.isActive = true,
    this.imageAsset,
    this.category = 'Jus Buah',
  });

  int get subtotalForOne => price;

  JuiceMenu copyWith({
    int? id,
    String? name,
    int? price,
    String? emoji,
    bool? isActive,
    String? imageAsset,
    String? category,
  }) {
    return JuiceMenu(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      emoji: emoji ?? this.emoji,
      isActive: isActive ?? this.isActive,
      imageAsset: imageAsset ?? this.imageAsset,
      category: category ?? this.category,
    );
  }

  /// Konversi ke Map untuk disimpan ke SQLite.
  Map<String, dynamic> toMap() {
    return {
      if (id != null) AppDatabase.colMenuId: id,
      AppDatabase.colMenuName: name,
      AppDatabase.colMenuEmoji: emoji,
      AppDatabase.colMenuPrice: price,
      AppDatabase.colMenuIsActive: isActive ? 1 : 0,
      AppDatabase.colMenuImageAsset: imageAsset,
    };
  }

  /// Buat JuiceMenu dari baris SQLite.
  factory JuiceMenu.fromMap(Map<String, dynamic> map) {
    return JuiceMenu(
      id: map[AppDatabase.colMenuId] as int?,
      name: map[AppDatabase.colMenuName] as String,
      emoji: map[AppDatabase.colMenuEmoji] as String? ?? '🥤',
      price: map[AppDatabase.colMenuPrice] as int,
      isActive: (map[AppDatabase.colMenuIsActive] as int?) == 1,
      imageAsset: map[AppDatabase.colMenuImageAsset] as String?,
      category: 'Jus Buah',
    );
  }

  @override
  String toString() => 'JuiceMenu(id: $id, name: $name, price: $price, category: $category)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is JuiceMenu && other.id == id);

  @override
  int get hashCode => id.hashCode;
}

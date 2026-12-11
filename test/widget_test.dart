import 'package:flutter_test/flutter_test.dart';
import 'package:apk_catetin/models/juice_menu.dart';
import 'package:apk_catetin/models/order_item.dart';
import 'package:apk_catetin/models/order_record.dart';
import 'package:apk_catetin/providers/cart_provider.dart';

void main() {
  group('JuiceMenu Model Tests', () {
    test('JuiceMenu serialization and default values', () {
      const menu = JuiceMenu(
        id: 1,
        name: 'Jus Alpukat',
        price: 15000,
        emoji: '🥑',
        isActive: true,
      );

      final map = menu.toMap();
      expect(map['id'], equals(1));
      expect(map['name'], equals('Jus Alpukat'));
      expect(map['price'], equals(15000));
      expect(map['is_active'], equals(1));

      final fromMap = JuiceMenu.fromMap(map);
      expect(fromMap.id, equals(1));
      expect(fromMap.name, equals('Jus Alpukat'));
      expect(fromMap.price, equals(15000));
      expect(fromMap.isActive, isTrue);
    });

    test('JuiceMenu copyWith preserves properties', () {
      const menu = JuiceMenu(
        id: 2,
        name: 'Jus Mangga',
        price: 12000,
        emoji: '🥭',
        isActive: true,
      );

      final modified = menu.copyWith(price: 14000, isActive: false);
      expect(modified.id, equals(2));
      expect(modified.name, equals('Jus Mangga'));
      expect(modified.price, equals(14000));
      expect(modified.isActive, isFalse);
    });
  });

  group('CartProvider Tests', () {
    test('Add items, calculate subtotal and total', () {
      final cart = CartProvider();
      expect(cart.isEmpty, isTrue);

      const menu1 = JuiceMenu(id: 1, name: 'Jus Alpukat', price: 15000, emoji: '🥑');
      const menu2 = JuiceMenu(id: 2, name: 'Jus Jeruk', price: 10000, emoji: '🍊');

      cart.addItem(
        menu: menu1,
        qty: 2,
        sugar: 'Tanpa Gula',
        ice: 'Sedikit Es',
        note: 'Gelas besar',
      );

      cart.addItem(
        menu: menu2,
        qty: 1,
        sugar: 'Gula Normal',
        ice: 'Es Normal',
      );

      expect(cart.isNotEmpty, isTrue);
      expect(cart.itemCount, equals(2));
      expect(cart.totalItems, equals(3)); // 2 + 1
      expect(cart.totalPrice, equals(40000)); // (15000*2) + (10000*1)

      // Test TANPA GULA flag
      expect(cart.items[0].isNoSugar, isTrue);
      expect(cart.items[0].hasSpecialRequest, isTrue);
      expect(cart.items[1].isNoSugar, isFalse);
    });

    test('Quantity increment, decrement, and removal', () {
      final cart = CartProvider();
      const menu = JuiceMenu(id: 1, name: 'Jus Alpukat', price: 15000, emoji: '🥑');

      cart.addItem(menu: menu, qty: 1);
      expect(cart.totalItems, equals(1));

      cart.increaseQty(0);
      expect(cart.totalItems, equals(2));
      expect(cart.totalPrice, equals(30000));

      cart.decreaseQty(0);
      expect(cart.totalItems, equals(1));

      // Decreasing at qty 1 removes the item
      cart.decreaseQty(0);
      expect(cart.isEmpty, isTrue);
    });

    test('Customer name management and clearing cart', () {
      final cart = CartProvider();
      const menu = JuiceMenu(id: 1, name: 'Jus Alpukat', price: 15000, emoji: '🥑');

      cart.addItem(menu: menu, qty: 1);
      cart.setCustomerName('Mas Joko');

      expect(cart.customerName, equals('Mas Joko'));
      expect(cart.items.length, equals(1));

      cart.clear();
      expect(cart.isEmpty, isTrue);
      expect(cart.customerName, isEmpty);
    });
  });

  group('OrderRecord & OrderItem Snapshot Tests', () {
    test('Snapshot preserves historical menu name and price even if menu changes', () {
      final item = OrderItem(
        menuId: 1,
        menuSnapshot: 'Jus Alpukat Musiman',
        priceSnapshot: 15000,
        qty: 2,
        sugar: 'Tanpa Gula',
        ice: 'Tanpa Es',
        note: 'Bungkus terpisah',
      );

      expect(item.subtotal, equals(30000));
      expect(item.isNoSugar, isTrue);

      final now = DateTime.now();
      final order = OrderRecord(
        id: 1,
        queueNumber: 1,
        customerName: 'Ibu Ani',
        status: OrderStatus.active,
        createdAt: now,
        items: [item],
        totalPrice: item.subtotal,
      );

      expect(order.displayName, equals('Ibu Ani'));
      expect(order.totalCups, equals(2));
      expect(order.totalPrice, equals(30000));
      expect(order.isActive, isTrue);
      expect(order.isCompleted, isFalse);

      // Selesaikan order
      final completedOrder = order.copyWith(
        status: OrderStatus.completed,
        completedAt: now.add(const Duration(minutes: 5)),
      );

      expect(completedOrder.isCompleted, isTrue);
      expect(completedOrder.completedAt, isNotNull);
    });
  });
}

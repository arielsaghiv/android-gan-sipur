import 'package:flutter_test/flutter_test.dart';
import 'package:android_gan_sipur/models/menu_item.dart';
import 'package:android_gan_sipur/providers/cart_provider.dart';

void main() {
  group('CartProvider', () {
    late CartProvider cartProvider;
    late MenuItem testMenuItem1;
    late MenuItem testMenuItem2;

    setUp(() {
      cartProvider = CartProvider();
      testMenuItem1 = MenuItem(
        id: '1',
        name: 'Item 1',
        description: 'Description 1',
        price: 29.99,
        category: 'Category 1',
      );
      testMenuItem2 = MenuItem(
        id: '2',
        name: 'Item 2',
        description: 'Description 2',
        price: 19.99,
        category: 'Category 2',
      );
    });

    test('should initialize with empty cart', () {
      expect(cartProvider.items, isEmpty);
      expect(cartProvider.isEmpty, true);
      expect(cartProvider.itemCount, 0);
      expect(cartProvider.totalPrice, 0.0);
    });

    test('should add item to cart', () {
      cartProvider.addItem(testMenuItem1);

      expect(cartProvider.items.length, 1);
      expect(cartProvider.items.first.menuItem, testMenuItem1);
      expect(cartProvider.items.first.quantity, 1);
      expect(cartProvider.isEmpty, false);
    });

    test('should add multiple different items', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      expect(cartProvider.items.length, 2);
      expect(cartProvider.itemCount, 2);
    });

    test('should increment quantity when adding existing item', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem1);

      expect(cartProvider.items.length, 1);
      expect(cartProvider.items.first.quantity, 2);
    });

    test('should add item with custom quantity', () {
      cartProvider.addItem(testMenuItem1, quantity: 5);

      expect(cartProvider.items.first.quantity, 5);
    });

    test('should add item with special instructions', () {
      cartProvider.addItem(
        testMenuItem1,
        specialInstructions: 'No onions',
      );

      expect(cartProvider.items.first.specialInstructions, 'No onions');
    });

    test('should remove item from cart', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      cartProvider.removeItem('1');

      expect(cartProvider.items.length, 1);
      expect(cartProvider.items.first.menuItem.id, '2');
    });

    test('should update quantity', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.updateQuantity('1', 5);

      expect(cartProvider.items.first.quantity, 5);
    });

    test('should remove item when updating quantity to zero', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.updateQuantity('1', 0);

      expect(cartProvider.items, isEmpty);
    });

    test('should remove item when updating quantity to negative', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.updateQuantity('1', -1);

      expect(cartProvider.items, isEmpty);
    });

    test('should increment quantity', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.incrementQuantity('1');

      expect(cartProvider.items.first.quantity, 2);
    });

    test('should increment quantity multiple times', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.incrementQuantity('1');
      cartProvider.incrementQuantity('1');
      cartProvider.incrementQuantity('1');

      expect(cartProvider.items.first.quantity, 4);
    });

    test('should decrement quantity', () {
      cartProvider.addItem(testMenuItem1, quantity: 3);
      cartProvider.decrementQuantity('1');

      expect(cartProvider.items.first.quantity, 2);
    });

    test('should remove item when decrementing quantity to zero', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.decrementQuantity('1');

      expect(cartProvider.items, isEmpty);
    });

    test('should calculate total item count correctly', () {
      cartProvider.addItem(testMenuItem1, quantity: 3);
      cartProvider.addItem(testMenuItem2, quantity: 2);

      expect(cartProvider.itemCount, 5);
    });

    test('should calculate total price correctly', () {
      cartProvider.addItem(testMenuItem1, quantity: 2);
      cartProvider.addItem(testMenuItem2, quantity: 1);

      final expected = (29.99 * 2) + (19.99 * 1);
      expect(cartProvider.totalPrice, expected);
    });

    test('should clear all items', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      cartProvider.clear();

      expect(cartProvider.items, isEmpty);
      expect(cartProvider.isEmpty, true);
    });

    test('should get item by id', () {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      final item = cartProvider.getItem('1');

      expect(item, isNotNull);
      expect(item?.menuItem.id, '1');
    });

    test('should return null when getting non-existent item', () {
      final item = cartProvider.getItem('999');

      expect(item, isNull);
    });

    test('should get quantity of item', () {
      cartProvider.addItem(testMenuItem1, quantity: 5);

      expect(cartProvider.getQuantity('1'), 5);
    });

    test('should return zero for quantity of non-existent item', () {
      expect(cartProvider.getQuantity('999'), 0);
    });

    test('should return unmodifiable list of items', () {
      cartProvider.addItem(testMenuItem1);

      final items = cartProvider.items;

      expect(() => items.clear(), throwsUnsupportedError);
    });

    test('should handle multiple operations in sequence', () {
      cartProvider.addItem(testMenuItem1, quantity: 2);
      cartProvider.addItem(testMenuItem2, quantity: 1);
      cartProvider.incrementQuantity('1');
      cartProvider.updateQuantity('2', 3);
      cartProvider.decrementQuantity('1');

      expect(cartProvider.items.length, 2);
      expect(cartProvider.getQuantity('1'), 2);
      expect(cartProvider.getQuantity('2'), 3);
      expect(cartProvider.itemCount, 5);
    });
  });
}

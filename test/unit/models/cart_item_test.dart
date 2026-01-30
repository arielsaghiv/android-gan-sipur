import 'package:flutter_test/flutter_test.dart';
import 'package:android_gan_sipur/models/menu_item.dart';
import 'package:android_gan_sipur/models/cart_item.dart';

void main() {
  group('CartItem', () {
    late MenuItem testMenuItem;

    setUp(() {
      testMenuItem = MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 29.99,
        category: 'Test Category',
      );
    });

    test('should create a CartItem with default quantity', () {
      final cartItem = CartItem(menuItem: testMenuItem);

      expect(cartItem.menuItem, testMenuItem);
      expect(cartItem.quantity, 1);
      expect(cartItem.specialInstructions, isNull);
    });

    test('should create a CartItem with custom quantity', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 3,
      );

      expect(cartItem.quantity, 3);
    });

    test('should create a CartItem with special instructions', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 2,
        specialInstructions: 'No onions please',
      );

      expect(cartItem.specialInstructions, 'No onions please');
    });

    test('should calculate total price correctly', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 3,
      );

      expect(cartItem.totalPrice, 89.97);
    });

    test('should calculate total price for single item', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 1,
      );

      expect(cartItem.totalPrice, 29.99);
    });

    test('should update total price when quantity changes', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 2,
      );

      expect(cartItem.totalPrice, 59.98);

      cartItem.quantity = 5;
      expect(cartItem.totalPrice, 149.95);
    });

    test('should serialize to JSON correctly', () {
      final cartItem = CartItem(
        menuItem: testMenuItem,
        quantity: 2,
        specialInstructions: 'Extra sauce',
      );

      final json = cartItem.toJson();

      expect(json['quantity'], 2);
      expect(json['specialInstructions'], 'Extra sauce');
      expect(json['menuItem'], isNotNull);
      expect(json['menuItem']['id'], '1');
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'menuItem': {
          'id': '1',
          'name': 'Test Item',
          'description': 'Test Description',
          'price': 29.99,
          'category': 'Test Category',
        },
        'quantity': 2,
        'specialInstructions': 'Extra sauce',
      };

      final cartItem = CartItem.fromJson(json);

      expect(cartItem.quantity, 2);
      expect(cartItem.specialInstructions, 'Extra sauce');
      expect(cartItem.menuItem.id, '1');
      expect(cartItem.menuItem.name, 'Test Item');
    });

    test('should deserialize from JSON without special instructions', () {
      final json = {
        'menuItem': {
          'id': '1',
          'name': 'Test Item',
          'description': 'Test Description',
          'price': 29.99,
          'category': 'Test Category',
        },
        'quantity': 1,
        'specialInstructions': null,
      };

      final cartItem = CartItem.fromJson(json);

      expect(cartItem.specialInstructions, isNull);
    });

    test('should create a copy with copyWith', () {
      final original = CartItem(
        menuItem: testMenuItem,
        quantity: 2,
        specialInstructions: 'Original instructions',
      );

      final copy = original.copyWith(
        quantity: 5,
        specialInstructions: 'Updated instructions',
      );

      expect(copy.menuItem, testMenuItem);
      expect(copy.quantity, 5);
      expect(copy.specialInstructions, 'Updated instructions');
    });

    test('should maintain original values when copyWith without parameters', () {
      final original = CartItem(
        menuItem: testMenuItem,
        quantity: 3,
        specialInstructions: 'Test',
      );

      final copy = original.copyWith();

      expect(copy.menuItem, original.menuItem);
      expect(copy.quantity, original.quantity);
      expect(copy.specialInstructions, original.specialInstructions);
    });

    test('should handle zero price correctly', () {
      final freeItem = MenuItem(
        id: '2',
        name: 'Free Item',
        description: 'Description',
        price: 0.0,
        category: 'Free',
      );

      final cartItem = CartItem(
        menuItem: freeItem,
        quantity: 5,
      );

      expect(cartItem.totalPrice, 0.0);
    });

    // New tests for quantity validation (Issue #61, #2, #7)
    test('should throw ArgumentError for quantity below 1', () {
      expect(
        () => CartItem(menuItem: testMenuItem, quantity: 0),
        throwsArgumentError,
      );
    });

    test('should throw ArgumentError for quantity above 99', () {
      expect(
        () => CartItem(menuItem: testMenuItem, quantity: 100),
        throwsArgumentError,
      );
    });

    test('should accept quantity at lower boundary (1)', () {
      final cartItem = CartItem(menuItem: testMenuItem, quantity: 1);
      expect(cartItem.quantity, 1);
    });

    test('should accept quantity at upper boundary (99)', () {
      final cartItem = CartItem(menuItem: testMenuItem, quantity: 99);
      expect(cartItem.quantity, 99);
    });

    test('should throw ArgumentError when setting quantity below 1', () {
      final cartItem = CartItem(menuItem: testMenuItem);
      expect(() => cartItem.quantity = 0, throwsArgumentError);
    });

    test('should throw ArgumentError when setting quantity above 99', () {
      final cartItem = CartItem(menuItem: testMenuItem);
      expect(() => cartItem.quantity = 100, throwsArgumentError);
    });

    test('should allow valid quantity updates', () {
      final cartItem = CartItem(menuItem: testMenuItem, quantity: 1);
      cartItem.quantity = 50;
      expect(cartItem.quantity, 50);
    });
  });
}

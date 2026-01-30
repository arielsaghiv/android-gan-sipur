import 'package:flutter_test/flutter_test.dart';
import 'package:android_gan_sipur/models/menu_item.dart';

void main() {
  group('MenuItem', () {
    test('should create a MenuItem with required fields', () {
      final menuItem = MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 29.99,
        category: 'Test Category',
      );

      expect(menuItem.id, '1');
      expect(menuItem.name, 'Test Item');
      expect(menuItem.description, 'Test Description');
      expect(menuItem.price, 29.99);
      expect(menuItem.category, 'Test Category');
      expect(menuItem.isAvailable, true);
      expect(menuItem.allergens, isEmpty);
      expect(menuItem.imageUrl, isNull);
    });

    test('should create a MenuItem with all fields', () {
      final menuItem = MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 29.99,
        category: 'Test Category',
        imageUrl: 'https://example.com/image.jpg',
        isAvailable: false,
        allergens: ['nuts', 'dairy'],
      );

      expect(menuItem.imageUrl, 'https://example.com/image.jpg');
      expect(menuItem.isAvailable, false);
      expect(menuItem.allergens, ['nuts', 'dairy']);
    });

    test('should serialize to JSON correctly', () {
      final menuItem = MenuItem(
        id: '1',
        name: 'Test Item',
        description: 'Test Description',
        price: 29.99,
        category: 'Test Category',
        imageUrl: 'https://example.com/image.jpg',
        isAvailable: true,
        allergens: ['nuts'],
      );

      final json = menuItem.toJson();

      expect(json['id'], '1');
      expect(json['name'], 'Test Item');
      expect(json['description'], 'Test Description');
      expect(json['price'], 29.99);
      expect(json['category'], 'Test Category');
      expect(json['imageUrl'], 'https://example.com/image.jpg');
      expect(json['isAvailable'], true);
      expect(json['allergens'], ['nuts']);
    });

    test('should deserialize from JSON correctly', () {
      final json = {
        'id': '1',
        'name': 'Test Item',
        'description': 'Test Description',
        'price': 29.99,
        'category': 'Test Category',
        'imageUrl': 'https://example.com/image.jpg',
        'isAvailable': true,
        'allergens': ['nuts', 'dairy'],
      };

      final menuItem = MenuItem.fromJson(json);

      expect(menuItem.id, '1');
      expect(menuItem.name, 'Test Item');
      expect(menuItem.description, 'Test Description');
      expect(menuItem.price, 29.99);
      expect(menuItem.category, 'Test Category');
      expect(menuItem.imageUrl, 'https://example.com/image.jpg');
      expect(menuItem.isAvailable, true);
      expect(menuItem.allergens, ['nuts', 'dairy']);
    });

    test('should deserialize from JSON with missing optional fields', () {
      final json = {
        'id': '1',
        'name': 'Test Item',
        'description': 'Test Description',
        'price': 29.99,
        'category': 'Test Category',
      };

      final menuItem = MenuItem.fromJson(json);

      expect(menuItem.imageUrl, isNull);
      expect(menuItem.isAvailable, true);
      expect(menuItem.allergens, isEmpty);
    });

    test('should handle price as integer in JSON', () {
      final json = {
        'id': '1',
        'name': 'Test Item',
        'description': 'Test Description',
        'price': 30,
        'category': 'Test Category',
      };

      final menuItem = MenuItem.fromJson(json);

      expect(menuItem.price, 30.0);
    });

    test('should create a copy with copyWith', () {
      final original = MenuItem(
        id: '1',
        name: 'Original',
        description: 'Description',
        price: 29.99,
        category: 'Category',
      );

      final copy = original.copyWith(
        name: 'Updated',
        price: 39.99,
      );

      expect(copy.id, '1');
      expect(copy.name, 'Updated');
      expect(copy.description, 'Description');
      expect(copy.price, 39.99);
      expect(copy.category, 'Category');
    });

    test('should maintain original values when copyWith without parameters', () {
      final original = MenuItem(
        id: '1',
        name: 'Original',
        description: 'Description',
        price: 29.99,
        category: 'Category',
      );

      final copy = original.copyWith();

      expect(copy.id, original.id);
      expect(copy.name, original.name);
      expect(copy.description, original.description);
      expect(copy.price, original.price);
      expect(copy.category, original.category);
    });

    // New tests for price validation (Issue #8, #6)
    test('should throw ArgumentError for negative price', () {
      expect(
        () => MenuItem(
          id: '1',
          name: 'Test',
          description: 'Test',
          price: -10.0,
          category: 'Test',
        ),
        throwsArgumentError,
      );
    });

    test('should accept zero price', () {
      final menuItem = MenuItem(
        id: '1',
        name: 'Free Item',
        description: 'Test',
        price: 0.0,
        category: 'Test',
      );
      expect(menuItem.price, 0.0);
    });

    // New tests for JSON validation (Issue #43)
    test('should throw FormatException for missing id', () {
      final json = {
        'name': 'Test',
        'description': 'Test',
        'price': 10.0,
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for invalid id type', () {
      final json = {
        'id': 123,
        'name': 'Test',
        'description': 'Test',
        'price': 10.0,
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for missing name', () {
      final json = {
        'id': '1',
        'description': 'Test',
        'price': 10.0,
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for missing price', () {
      final json = {
        'id': '1',
        'name': 'Test',
        'description': 'Test',
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for invalid price type', () {
      final json = {
        'id': '1',
        'name': 'Test',
        'description': 'Test',
        'price': 'invalid',
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for negative price in JSON', () {
      final json = {
        'id': '1',
        'name': 'Test',
        'description': 'Test',
        'price': -10.0,
        'category': 'Test',
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });

    test('should throw FormatException for missing category', () {
      final json = {
        'id': '1',
        'name': 'Test',
        'description': 'Test',
        'price': 10.0,
      };
      expect(() => MenuItem.fromJson(json), throwsFormatException);
    });
  });
}

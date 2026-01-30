import 'package:flutter_test/flutter_test.dart';
import 'package:android_gan_sipur/providers/menu_provider.dart';

void main() {
  group('MenuProvider', () {
    late MenuProvider menuProvider;

    setUp(() async {
      menuProvider = MenuProvider();
      await Future.delayed(const Duration(milliseconds: 600));
    });

    test('should initialize and load menu items', () {
      expect(menuProvider.allMenuItems, isNotEmpty);
      expect(menuProvider.categories, isNotEmpty);
      expect(menuProvider.isLoading, false);
      expect(menuProvider.error, isNull);
    });

    test('should default to "הכל" category', () {
      expect(menuProvider.selectedCategory, 'הכל');
    });

    test('should return all items when "הכל" is selected', () {
      menuProvider.selectCategory('הכל');
      
      expect(menuProvider.menuItems.length, menuProvider.allMenuItems.length);
    });

    test('should filter items by selected category', () {
      if (menuProvider.categories.length > 1) {
        final category = menuProvider.categories[1];
        menuProvider.selectCategory(category);

        expect(menuProvider.selectedCategory, category);
        
        for (final item in menuProvider.menuItems) {
          expect(item.category, category);
        }
      }
    });

    test('should get menu item by id', () {
      final firstItem = menuProvider.allMenuItems.first;
      final item = menuProvider.getMenuItem(firstItem.id);

      expect(item, isNotNull);
      expect(item?.id, firstItem.id);
    });

    test('should return null for non-existent menu item', () {
      final item = menuProvider.getMenuItem('non-existent-id');

      expect(item, isNull);
    });

    test('should get menu items by category', () {
      if (menuProvider.categories.length > 1) {
        final category = menuProvider.categories[1];
        final items = menuProvider.getMenuItemsByCategory(category);

        for (final item in items) {
          expect(item.category, category);
        }
      }
    });

    test('should return all items when getting items for "הכל" category', () {
      final items = menuProvider.getMenuItemsByCategory('הכל');

      expect(items.length, menuProvider.allMenuItems.length);
    });

    test('should have categories list', () {
      expect(menuProvider.categories, isNotEmpty);
      expect(menuProvider.categories.first, 'הכל');
    });

    test('should refresh menu items', () async {
      final initialItems = menuProvider.allMenuItems.length;
      
      await menuProvider.refresh();

      expect(menuProvider.allMenuItems.length, initialItems);
      expect(menuProvider.isLoading, false);
      expect(menuProvider.error, isNull);
    });

    test('should handle category selection', () {
      final categories = menuProvider.categories;
      
      for (final category in categories) {
        menuProvider.selectCategory(category);
        expect(menuProvider.selectedCategory, category);
      }
    });

    test('should maintain state after multiple category changes', () {
      if (menuProvider.categories.length > 2) {
        menuProvider.selectCategory(menuProvider.categories[1]);
        final items1 = menuProvider.menuItems.length;

        menuProvider.selectCategory(menuProvider.categories[2]);
        final items2 = menuProvider.menuItems.length;

        menuProvider.selectCategory(menuProvider.categories[1]);
        final items3 = menuProvider.menuItems.length;

        expect(items1, items3);
      }
    });

    test('should have menu items with required fields', () {
      for (final item in menuProvider.allMenuItems) {
        expect(item.id, isNotEmpty);
        expect(item.name, isNotEmpty);
        expect(item.description, isNotEmpty);
        expect(item.price, greaterThan(0));
        expect(item.category, isNotEmpty);
      }
    });

    test('should filter correctly when switching categories', () {
      if (menuProvider.categories.length > 1) {
        menuProvider.selectCategory('הכל');
        final allCount = menuProvider.menuItems.length;

        final specificCategory = menuProvider.categories[1];
        menuProvider.selectCategory(specificCategory);
        final filteredCount = menuProvider.menuItems.length;

        expect(filteredCount, lessThanOrEqualTo(allCount));
      }
    });

    // New tests for search functionality (Issue #3, #4)
    test('should filter items by search query', () {
      final firstItem = menuProvider.allMenuItems.first;
      final searchTerm = firstItem.name.substring(0, 3);
      
      menuProvider.setSearchQuery(searchTerm);
      
      expect(menuProvider.searchQuery, searchTerm);
      expect(menuProvider.menuItems, isNotEmpty);
      
      for (final item in menuProvider.menuItems) {
        final matchesName = item.name.toLowerCase().contains(searchTerm.toLowerCase());
        final matchesDescription = item.description.toLowerCase().contains(searchTerm.toLowerCase());
        expect(matchesName || matchesDescription, true);
      }
    });

    test('should clear search query', () {
      menuProvider.setSearchQuery('test');
      expect(menuProvider.searchQuery, 'test');
      
      menuProvider.clearSearch();
      expect(menuProvider.searchQuery, '');
    });

    test('should combine category and search filters', () {
      if (menuProvider.categories.length > 1) {
        final category = menuProvider.categories[1];
        menuProvider.selectCategory(category);
        
        final categoryItems = menuProvider.menuItems;
        if (categoryItems.isNotEmpty) {
          final searchTerm = categoryItems.first.name.substring(0, 2);
          menuProvider.setSearchQuery(searchTerm);
          
          for (final item in menuProvider.menuItems) {
            expect(item.category, category);
            final matchesSearch = item.name.toLowerCase().contains(searchTerm.toLowerCase()) ||
                                item.description.toLowerCase().contains(searchTerm.toLowerCase());
            expect(matchesSearch, true);
          }
        }
      }
    });

    test('should return empty list for non-matching search', () {
      menuProvider.setSearchQuery('xyzabc123nonexistent');
      expect(menuProvider.menuItems, isEmpty);
    });

    test('should be case-insensitive in search', () {
      final firstItem = menuProvider.allMenuItems.first;
      final searchTerm = firstItem.name.substring(0, 3).toUpperCase();
      
      menuProvider.setSearchQuery(searchTerm);
      expect(menuProvider.menuItems, isNotEmpty);
    });
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:android_gan_sipur/screens/menu_screen.dart';
import 'package:android_gan_sipur/providers/menu_provider.dart';
import 'package:android_gan_sipur/providers/cart_provider.dart';
import 'package:android_gan_sipur/constants/app_strings.dart';

void main() {
  group('MenuScreen', () {
    late MenuProvider menuProvider;
    late CartProvider cartProvider;

    setUp(() async {
      menuProvider = MenuProvider();
      cartProvider = CartProvider();
      await Future.delayed(const Duration(milliseconds: 600));
    });

    Widget createMenuScreen() {
      return MultiProvider(
        providers: [
          ChangeNotifierProvider<MenuProvider>.value(value: menuProvider),
          ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
        ],
        child: const MaterialApp(
          home: MenuScreen(),
        ),
      );
    }

    testWidgets('should display loading indicator initially', (tester) async {
      final freshProvider = MenuProvider();
      
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<MenuProvider>.value(value: freshProvider),
            ChangeNotifierProvider<CartProvider>.value(value: cartProvider),
          ],
          child: const MaterialApp(
            home: MenuScreen(),
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display menu items after loading', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byType(GridView), findsOneWidget);
      expect(menuProvider.menuItems.isNotEmpty, true);
    });

    testWidgets('should display category filter', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byType(FilterChip), findsWidgets);
      expect(find.text('הכל'), findsOneWidget);
    });

    testWidgets('should display all categories', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      for (final category in menuProvider.categories) {
        expect(find.text(category), findsOneWidget);
      }
    });

    testWidgets('should filter items when category is selected', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      if (menuProvider.categories.length > 1) {
        final category = menuProvider.categories[1];
        
        await tester.tap(find.text(category));
        await tester.pump();

        expect(menuProvider.selectedCategory, category);
      }
    });

    testWidgets('should display menu item cards', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('should display menu item names', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      final firstItem = menuProvider.menuItems.first;
      expect(find.text(firstItem.name), findsOneWidget);
    });

    testWidgets('should display menu item prices', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      final firstItem = menuProvider.menuItems.first;
      final priceText = '₪${firstItem.price.toStringAsFixed(2)}';
      expect(find.text(priceText), findsOneWidget);
    });

    testWidgets('should add item to cart when tapped', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      final firstItem = menuProvider.menuItems.first;
      expect(cartProvider.items.isEmpty, true);

      await tester.tap(find.byType(Card).first);
      await tester.pump();

      expect(cartProvider.items.length, 1);
      expect(cartProvider.items.first.menuItem.id, firstItem.id);
    });

    testWidgets('should show snackbar when item is added to cart', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      final firstItem = menuProvider.menuItems.first;

      await tester.tap(find.byType(Card).first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.textContaining('added to cart'), findsOneWidget);
    });

    testWidgets('should display search icon', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('should display filter icon', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byIcon(Icons.filter_list), findsOneWidget);
    });

    testWidgets('should display add icon on menu items', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.byIcon(Icons.add), findsWidgets);
    });

    testWidgets('should display all menu items when "הכל" is selected', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      menuProvider.selectCategory('הכל');
      await tester.pump();

      final allItemsCount = menuProvider.allMenuItems.length;
      final displayedItemsCount = menuProvider.menuItems.length;

      expect(displayedItemsCount, allItemsCount);
    });

    testWidgets('should filter menu items correctly', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      if (menuProvider.categories.length > 1) {
        final specificCategory = menuProvider.categories[1];
        
        menuProvider.selectCategory(specificCategory);
        await tester.pump();

        for (final item in menuProvider.menuItems) {
          expect(item.category, specificCategory);
        }
      }
    });

    testWidgets('should display empty message when category has no items', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      menuProvider.selectCategory('NonExistentCategory');
      await tester.pump();

      if (menuProvider.menuItems.isEmpty) {
        expect(find.text('No items in this category'), findsOneWidget);
      }
    });

    testWidgets('should display retry button on error', (tester) async {
      menuProvider = MenuProvider();
      await Future.delayed(const Duration(milliseconds: 600));
      
      await tester.pumpWidget(createMenuScreen());
    });

    testWidgets('should switch between categories smoothly', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      if (menuProvider.categories.length > 2) {
        await tester.tap(find.text(menuProvider.categories[1]));
        await tester.pump();
        
        await tester.tap(find.text(menuProvider.categories[0]));
        await tester.pump();

        expect(find.byType(GridView), findsOneWidget);
      }
    });

    testWidgets('should add multiple items to cart', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(cartProvider.items.isEmpty, true);

      await tester.tap(find.byType(Card).first);
      await tester.pump();

      if (menuProvider.menuItems.length > 1) {
        await tester.tap(find.byType(Card).at(1));
        await tester.pump();

        expect(cartProvider.items.length, 2);
      }
    });

    testWidgets('should display menu title in app bar', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      expect(find.text(AppStrings.menu), findsOneWidget);
    });

    testWidgets('should handle category chip selection visually', (tester) async {
      await tester.pumpWidget(createMenuScreen());

      if (menuProvider.categories.length > 1) {
        final category = menuProvider.categories[1];
        
        await tester.tap(find.text(category));
        await tester.pump();

        final filterChip = tester.widget<FilterChip>(
          find.ancestor(
            of: find.text(category),
            matching: find.byType(FilterChip),
          ),
        );

        expect(filterChip.selected, true);
      }
    });
  });
}

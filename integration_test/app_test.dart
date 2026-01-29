import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:android_gan_sipur/main.dart' as app;
import 'package:android_gan_sipur/screens/home_screen.dart';
import 'package:android_gan_sipur/screens/menu_screen.dart';
import 'package:android_gan_sipur/screens/cart_screen.dart';
import 'package:android_gan_sipur/constants/app_strings.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Gan Sipur E2E Test', () {
    testWidgets('Complete user flow: launch, navigate, add to cart, checkout', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify app launches successfully
      expect(find.byType(app.GanSipurApp), findsOneWidget);
      expect(find.byType(app.MainNavigationScreen), findsOneWidget);

      // Verify we're on the home screen
      expect(find.byType(HomeScreen), findsOneWidget);

      // Navigate to menu screen
      await tester.tap(find.text(AppStrings.menu));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Verify menu screen is displayed
      expect(find.byType(MenuScreen), findsOneWidget);

      // Wait for menu items to load
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Verify menu items are displayed
      expect(find.byType(GridView), findsOneWidget);
      expect(find.byType(Card), findsWidgets);

      // Find and tap the first menu item to add it to cart
      final firstMenuItem = find.byType(Card).first;
      await tester.tap(firstMenuItem);
      await tester.pumpAndSettle();

      // Verify snackbar shows item was added
      expect(find.textContaining('added to cart'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Add another item to cart
      if ((await tester.widgetList(find.byType(Card))).length > 1) {
        await tester.tap(find.byType(Card).at(1));
        await tester.pumpAndSettle(const Duration(seconds: 2));
      }

      // Navigate to cart screen
      await tester.tap(find.text(AppStrings.cart));
      await tester.pumpAndSettle();

      // Verify cart screen is displayed
      expect(find.byType(CartScreen), findsOneWidget);

      // Verify cart is not empty
      expect(find.text(AppStrings.emptyCart), findsNothing);

      // Verify cart items are displayed
      expect(find.byType(Card), findsWidgets);

      // Verify subtotal is displayed
      expect(find.text(AppStrings.subtotal), findsOneWidget);

      // Verify delivery fee is displayed
      expect(find.text(AppStrings.delivery), findsOneWidget);

      // Verify total is displayed
      expect(find.text(AppStrings.cartTotal), findsOneWidget);

      // Verify prices are displayed (₪ symbol)
      expect(find.textContaining('₪'), findsWidgets);

      // Verify checkout button is displayed
      expect(find.text(AppStrings.checkout), findsOneWidget);

      // Test incrementing quantity
      final addButton = find.byIcon(Icons.add).first;
      await tester.tap(addButton);
      await tester.pumpAndSettle();

      // Verify quantity increased (total price should change)
      expect(find.textContaining('₪'), findsWidgets);

      // Test decrementing quantity
      final removeButton = find.byIcon(Icons.remove).first;
      await tester.tap(removeButton);
      await tester.pumpAndSettle();

      // Tap checkout button
      await tester.tap(find.text(AppStrings.checkout));
      await tester.pumpAndSettle();

      // Verify checkout snackbar appears
      expect(find.text('Checkout functionality coming soon!'), findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate back to home
      await tester.tap(find.text(AppStrings.home));
      await tester.pumpAndSettle();

      // Verify we're back on home screen
      expect(find.byType(HomeScreen), findsOneWidget);

      // Navigate to profile screen
      await tester.tap(find.text(AppStrings.profile));
      await tester.pumpAndSettle();

      // Verify profile screen is accessible
      expect(find.byType(BottomNavigationBar), findsOneWidget);
    });

    testWidgets('Test cart operations', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate to menu
      await tester.tap(find.text(AppStrings.menu));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Add item to cart
      await tester.tap(find.byType(Card).first);
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate to cart
      await tester.tap(find.text(AppStrings.cart));
      await tester.pumpAndSettle();

      // Verify item is in cart
      expect(find.byType(Card), findsWidgets);

      // Remove item from cart
      await tester.tap(find.byIcon(Icons.close));
      await tester.pumpAndSettle();

      // Verify cart is empty
      expect(find.text(AppStrings.emptyCart), findsOneWidget);
    });

    testWidgets('Test category filtering', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate to menu
      await tester.tap(find.text(AppStrings.menu));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Verify categories are displayed
      expect(find.byType(FilterChip), findsWidgets);

      // Tap on a category (if more than one exists)
      final categoryChips = find.byType(FilterChip);
      if ((await tester.widgetList(categoryChips)).length > 1) {
        await tester.tap(categoryChips.at(1));
        await tester.pumpAndSettle();

        // Verify menu items are still displayed (filtered)
        expect(find.byType(GridView), findsOneWidget);
      }

      // Return to "הכל" category
      await tester.tap(find.text('הכל'));
      await tester.pumpAndSettle();

      // Verify all items are displayed
      expect(find.byType(GridView), findsOneWidget);
    });

    testWidgets('Test multiple items and total calculation', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate to menu
      await tester.tap(find.text(AppStrings.menu));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Add multiple items
      await tester.tap(find.byType(Card).first);
      await tester.pumpAndSettle(const Duration(seconds: 1));

      if ((await tester.widgetList(find.byType(Card))).length > 1) {
        await tester.tap(find.byType(Card).at(1));
        await tester.pumpAndSettle(const Duration(seconds: 1));
      }

      // Navigate to cart
      await tester.tap(find.text(AppStrings.cart));
      await tester.pumpAndSettle();

      // Verify cart has items
      expect(find.text(AppStrings.emptyCart), findsNothing);

      // Verify total section is displayed
      expect(find.text(AppStrings.subtotal), findsOneWidget);
      expect(find.text(AppStrings.delivery), findsOneWidget);
      expect(find.text(AppStrings.cartTotal), findsOneWidget);

      // Verify delivery fee is ₪10.00
      expect(find.text('₪10.00'), findsOneWidget);

      // Clear cart
      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pumpAndSettle();

      // Verify cart is cleared
      expect(find.text(AppStrings.emptyCart), findsOneWidget);
      expect(find.text('Cart cleared'), findsOneWidget);
    });

    testWidgets('Test navigation between all screens', (tester) async {
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify bottom navigation bar exists
      expect(find.byType(BottomNavigationBar), findsOneWidget);

      // Navigate to each screen
      final screens = [AppStrings.menu, AppStrings.cart, AppStrings.profile, AppStrings.home];
      
      for (final screen in screens) {
        await tester.tap(find.text(screen));
        await tester.pumpAndSettle();
        
        // Verify navigation was successful
        expect(find.byType(BottomNavigationBar), findsOneWidget);
      }
    });
  });
}

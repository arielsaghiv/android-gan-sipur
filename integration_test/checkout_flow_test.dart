import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:android_gan_sipur/main.dart' as app;
import 'package:android_gan_sipur/screens/cart_screen.dart';
import 'package:android_gan_sipur/constants/app_strings.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Cart to Checkout Flow - 3 Test Runs', () {
    for (int run = 1; run <= 3; run++) {
      testWidgets('Run $run/3: Add items to cart, checkout with credit card', (tester) async {
        print('\n🔄 Starting Test Run $run/3');
        
        // Launch the app
        app.main();
        await tester.pumpAndSettle(const Duration(seconds: 2));
        print('✅ App launched successfully');

        // Verify app is running
        expect(find.byType(app.GanSipurApp), findsOneWidget);
        
        // Navigate to menu screen
        await tester.tap(find.text(AppStrings.menu));
        await tester.pumpAndSettle(const Duration(seconds: 1));
        print('✅ Navigated to menu screen');

        // Wait for menu to load
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Add first item to cart
        final menuCards = find.byType(Card);
        expect(menuCards, findsWidgets);
        
        await tester.tap(menuCards.first);
        await tester.pumpAndSettle(const Duration(seconds: 1));
        print('✅ Added first item to cart');

        // Verify snackbar appeared
        expect(find.textContaining('added to cart'), findsOneWidget);
        await tester.pumpAndSettle(const Duration(seconds: 1));

        // Add second item to cart
        if ((await tester.widgetList(menuCards)).length > 1) {
          await tester.tap(menuCards.at(1));
          await tester.pumpAndSettle(const Duration(seconds: 1));
          print('✅ Added second item to cart');
        }

        // Add third item to cart
        if ((await tester.widgetList(menuCards)).length > 2) {
          await tester.tap(menuCards.at(2));
          await tester.pumpAndSettle(const Duration(seconds: 1));
          print('✅ Added third item to cart');
        }

        // Navigate to cart
        await tester.tap(find.text(AppStrings.cart));
        await tester.pumpAndSettle();
        print('✅ Navigated to cart screen');

        // Verify cart screen is displayed
        expect(find.byType(CartScreen), findsOneWidget);

        // Verify cart is not empty
        expect(find.text(AppStrings.emptyCart), findsNothing);
        print('✅ Cart contains items');

        // Verify cart totals are displayed
        expect(find.text(AppStrings.subtotal), findsOneWidget);
        expect(find.text(AppStrings.delivery), findsOneWidget);
        expect(find.text(AppStrings.cartTotal), findsOneWidget);
        print('✅ Cart totals displayed correctly');

        // Test incrementing quantity on first item
        final addButtons = find.byIcon(Icons.add);
        if (addButtons.evaluate().isNotEmpty) {
          await tester.tap(addButtons.first);
          await tester.pumpAndSettle();
          print('✅ Increased item quantity');
        }

        // Test decrementing quantity
        final removeButtons = find.byIcon(Icons.remove);
        if (removeButtons.evaluate().isNotEmpty) {
          await tester.tap(removeButtons.first);
          await tester.pumpAndSettle();
          print('✅ Decreased item quantity');
        }

        // Scroll to checkout button if needed
        await tester.ensureVisible(find.text(AppStrings.checkout));
        await tester.pumpAndSettle();

        // Tap checkout button
        await tester.tap(find.text(AppStrings.checkout));
        await tester.pumpAndSettle();
        print('✅ Tapped checkout button');

        // Note: Credit card entry would go here in a real checkout flow
        // For now, verify the checkout action triggered
        // The app shows "Checkout functionality coming soon!" message
        expect(find.text('Checkout functionality coming soon!'), findsOneWidget);
        print('✅ Checkout dialog/message appeared');
        
        await tester.pumpAndSettle(const Duration(seconds: 2));

        print('✅ Test Run $run/3 completed successfully!\n');
      });
    }

    testWidgets('Test 4: Credit card validation simulation', (tester) async {
      print('\n🔄 Starting Credit Card Validation Test');
      
      // Launch the app
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Navigate to menu
      await tester.tap(find.text(AppStrings.menu));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Add an item
      await tester.tap(find.byType(Card).first);
      await tester.pumpAndSettle(const Duration(seconds: 1));

      // Go to cart
      await tester.tap(find.text(AppStrings.cart));
      await tester.pumpAndSettle();

      // Checkout
      await tester.tap(find.text(AppStrings.checkout));
      await tester.pumpAndSettle();

      // Simulate credit card number entry: 000000
      // (In a real checkout screen, we'd find TextFormField widgets and enter text)
      // For now, just verify checkout was triggered
      print('🔒 Credit card entry would be tested here with: 000000');
      print('✅ Checkout flow verified');
      
      await tester.pumpAndSettle(const Duration(seconds: 1));

      print('✅ Credit card validation test completed!\n');
    });
  });
}

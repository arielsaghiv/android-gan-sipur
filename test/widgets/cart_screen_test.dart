import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:android_gan_sipur/screens/cart_screen.dart';
import 'package:android_gan_sipur/providers/cart_provider.dart';
import 'package:android_gan_sipur/models/menu_item.dart';
import 'package:android_gan_sipur/constants/app_strings.dart';

void main() {
  group('CartScreen', () {
    late CartProvider cartProvider;
    late MenuItem testMenuItem1;
    late MenuItem testMenuItem2;

    setUp(() {
      cartProvider = CartProvider();
      testMenuItem1 = MenuItem(
        id: '1',
        name: 'Falafel',
        description: 'Fresh falafel',
        price: 25.00,
        category: 'Main',
      );
      testMenuItem2 = MenuItem(
        id: '2',
        name: 'Hummus',
        description: 'Creamy hummus',
        price: 15.00,
        category: 'Appetizer',
      );
    });

    Widget createCartScreen() {
      return ChangeNotifierProvider<CartProvider>.value(
        value: cartProvider,
        child: const MaterialApp(
          home: CartScreen(),
        ),
      );
    }

    testWidgets('should display empty cart message when cart is empty', (tester) async {
      await tester.pumpWidget(createCartScreen());

      expect(find.text(AppStrings.emptyCart), findsOneWidget);
      expect(find.byIcon(Icons.shopping_cart_outlined), findsOneWidget);
    });

    testWidgets('should display continue shopping button when cart is empty', (tester) async {
      await tester.pumpWidget(createCartScreen());

      expect(find.text(AppStrings.continueShopping), findsOneWidget);
    });

    testWidgets('should display cart items when cart has items', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('Falafel'), findsOneWidget);
      expect(find.textContaining('₪25.00'), findsWidgets);
    });

    testWidgets('should display multiple cart items', (tester) async {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('Falafel'), findsOneWidget);
      expect(find.text('Hummus'), findsOneWidget);
    });

    testWidgets('should display correct quantity for each item', (tester) async {
      cartProvider.addItem(testMenuItem1, quantity: 3);
      cartProvider.addItem(testMenuItem2, quantity: 2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('3'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('should increment quantity when plus button is tapped', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add).first);
      await tester.pump();

      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('should decrement quantity when minus button is tapped', (tester) async {
      cartProvider.addItem(testMenuItem1, quantity: 2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.remove).first);
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
    });

    testWidgets('should remove item when quantity reaches zero', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('Falafel'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.remove).first);
      await tester.pump();

      expect(find.text('Falafel'), findsNothing);
      expect(find.text(AppStrings.emptyCart), findsOneWidget);
    });

    testWidgets('should remove item when close button is tapped', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('Falafel'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.close));
      await tester.pump();

      expect(find.text('Falafel'), findsNothing);
      expect(find.text(AppStrings.emptyCart), findsOneWidget);
    });

    testWidgets('should display subtotal correctly', (tester) async {
      cartProvider.addItem(testMenuItem1, quantity: 2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('₪50.00'), findsOneWidget);
    });

    testWidgets('should display delivery fee', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('₪10.00'), findsOneWidget);
    });

    testWidgets('should display total correctly', (tester) async {
      cartProvider.addItem(testMenuItem1, quantity: 2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('₪60.00'), findsOneWidget);
    });

    testWidgets('should display checkout button when cart has items', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text(AppStrings.checkout), findsOneWidget);
    });

    testWidgets('should show snackbar when checkout is tapped', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      await tester.tap(find.text(AppStrings.checkout));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Checkout functionality coming soon!'), findsOneWidget);
    });

    testWidgets('should display clear cart button when cart has items', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    });

    testWidgets('should clear all items when clear button is tapped', (tester) async {
      cartProvider.addItem(testMenuItem1);
      cartProvider.addItem(testMenuItem2);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('Falafel'), findsOneWidget);
      expect(find.text('Hummus'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();

      expect(find.text('Falafel'), findsNothing);
      expect(find.text('Hummus'), findsNothing);
      expect(find.text(AppStrings.emptyCart), findsOneWidget);
    });

    testWidgets('should show snackbar when cart is cleared', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('Cart cleared'), findsOneWidget);
    });

    testWidgets('should not display clear button when cart is empty', (tester) async {
      await tester.pumpWidget(createCartScreen());

      expect(find.byIcon(Icons.delete_outline), findsNothing);
    });

    testWidgets('should update total when items are modified', (tester) async {
      cartProvider.addItem(testMenuItem1);

      await tester.pumpWidget(createCartScreen());
      await tester.pump();

      expect(find.text('₪35.00'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.add).first);
      await tester.pump();

      expect(find.text('₪60.00'), findsOneWidget);
    });
  });
}

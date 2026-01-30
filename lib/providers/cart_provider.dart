import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/cart_item.dart';
import '../models/menu_item.dart';

class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];
  static const String _cartKey = 'cart_items';
  bool _isInitialized = false;

  List<CartItem> get items => List.unmodifiable(_items);
  
  bool get isInitialized => _isInitialized;

  Future<void> loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = prefs.getString(_cartKey);
      if (cartJson != null) {
        final List<dynamic> cartList = json.decode(cartJson);
        _items.clear();
        for (var item in cartList) {
          _items.add(CartItem.fromJson(item));
        }
      }
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading cart: $e');
      _isInitialized = true;
    }
  }

  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cartJson = json.encode(_items.map((item) => item.toJson()).toList());
      await prefs.setString(_cartKey, cartJson);
    } catch (e) {
      debugPrint('Error saving cart: $e');
    }
  }

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  // Checkout-specific getters
  double get subtotal => totalPrice;
  
  double get deliveryFee => isEmpty ? 0.0 : 10.0;
  
  double get total => subtotal + deliveryFee;

  bool get isEmpty => _items.isEmpty;

  void addItem(MenuItem menuItem, {int quantity = 1, String? specialInstructions}) {
    final existingIndex = _items.indexWhere((item) => item.menuItem.id == menuItem.id);

    if (existingIndex >= 0) {
      final newQuantity = _items[existingIndex].quantity + quantity;
      if (newQuantity > CartItem.maxQuantity) {
        throw ArgumentError('Cannot add more than ${CartItem.maxQuantity} items');
      }
      _items[existingIndex].quantity = newQuantity;
    } else {
      if (quantity > CartItem.maxQuantity) {
        throw ArgumentError('Cannot add more than ${CartItem.maxQuantity} items');
      }
      _items.add(CartItem(
        menuItem: menuItem,
        quantity: quantity,
        specialInstructions: specialInstructions,
      ));
    }
    notifyListeners();
    _saveCart();
  }

  void removeItem(String menuItemId) {
    _items.removeWhere((item) => item.menuItem.id == menuItemId);
    notifyListeners();
    _saveCart();
  }

  void updateQuantity(String menuItemId, int quantity) {
    if (quantity <= 0) {
      removeItem(menuItemId);
      return;
    }
    
    if (quantity > CartItem.maxQuantity) {
      throw ArgumentError('Cannot have more than ${CartItem.maxQuantity} items');
    }

    final index = _items.indexWhere((item) => item.menuItem.id == menuItemId);
    if (index >= 0) {
      _items[index].quantity = quantity;
      notifyListeners();
      _saveCart();
    }
  }

  void incrementQuantity(String menuItemId) {
    final index = _items.indexWhere((item) => item.menuItem.id == menuItemId);
    if (index >= 0) {
      if (_items[index].quantity >= CartItem.maxQuantity) {
        throw ArgumentError('Cannot have more than ${CartItem.maxQuantity} items');
      }
      _items[index].quantity++;
      notifyListeners();
      _saveCart();
    }
  }

  void decrementQuantity(String menuItemId) {
    final index = _items.indexWhere((item) => item.menuItem.id == menuItemId);
    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
      _saveCart();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
    _saveCart();
  }

  CartItem? getItem(String menuItemId) {
    try {
      return _items.firstWhere((item) => item.menuItem.id == menuItemId);
    } catch (e) {
      return null;
    }
  }

  int getQuantity(String menuItemId) {
    final item = getItem(menuItemId);
    return item?.quantity ?? 0;
  }
}

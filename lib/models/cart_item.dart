import 'menu_item.dart';

class CartItem {
  static const int maxQuantity = 99;
  
  final MenuItem menuItem;
  int _quantity;
  final String? specialInstructions;

  CartItem({
    required this.menuItem,
    int quantity = 1,
    this.specialInstructions,
  }) : _quantity = quantity {
    if (quantity < 1 || quantity > maxQuantity) {
      throw ArgumentError('Quantity must be between 1 and $maxQuantity');
    }
  }
  
  int get quantity => _quantity;
  
  set quantity(int value) {
    if (value < 1 || value > maxQuantity) {
      throw ArgumentError('Quantity must be between 1 and $maxQuantity');
    }
    _quantity = value;
  }

  double get totalPrice => menuItem.price * _quantity;

  CartItem copyWith({
    MenuItem? menuItem,
    int? quantity,
    String? specialInstructions,
  }) {
    return CartItem(
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? _quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'menuItem': menuItem.toJson(),
      'quantity': _quantity,
      'specialInstructions': specialInstructions,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      menuItem: MenuItem.fromJson(json['menuItem'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      specialInstructions: json['specialInstructions'] as String?,
    );
  }
}

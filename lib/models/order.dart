import 'cart_item.dart';

/// Represents a customer order
class Order {
  final String? id;
  final List<CartItem> items;
  final CustomerInfo customerInfo;
  final PaymentInfo paymentInfo;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final DateTime createdAt;
  final OrderStatus status;
  final String? notes;

  Order({
    this.id,
    required this.items,
    required this.customerInfo,
    required this.paymentInfo,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    DateTime? createdAt,
    this.status = OrderStatus.pending,
    this.notes,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'items': items.map((item) => item.toJson()).toList(),
      'customerInfo': customerInfo.toJson(),
      'paymentInfo': paymentInfo.toJson(),
      'subtotal': subtotal,
      'deliveryFee': deliveryFee,
      'total': total,
      'createdAt': createdAt.toIso8601String(),
      'status': status.toString().split('.').last,
      'notes': notes,
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String?,
      items: (json['items'] as List<dynamic>)
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      customerInfo: CustomerInfo.fromJson(
        json['customerInfo'] as Map<String, dynamic>,
      ),
      paymentInfo: PaymentInfo.fromJson(
        json['paymentInfo'] as Map<String, dynamic>,
      ),
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryFee: (json['deliveryFee'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      status: OrderStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      notes: json['notes'] as String?,
    );
  }
}

/// Customer information for order
class CustomerInfo {
  final String name;
  final String phone;
  final String address;
  final String city;
  final String? apartment;
  final String? floor;
  final String? entrance;
  final String? notes;

  CustomerInfo({
    required this.name,
    required this.phone,
    required this.address,
    required this.city,
    this.apartment,
    this.floor,
    this.entrance,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'address': address,
      'city': city,
      'apartment': apartment,
      'floor': floor,
      'entrance': entrance,
      'notes': notes,
    };
  }

  factory CustomerInfo.fromJson(Map<String, dynamic> json) {
    return CustomerInfo(
      name: json['name'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
      apartment: json['apartment'] as String?,
      floor: json['floor'] as String?,
      entrance: json['entrance'] as String?,
      notes: json['notes'] as String?,
    );
  }
}

/// Payment information for order
class PaymentInfo {
  final PaymentMethod method;
  final String? cardNumber; // Last 4 digits only
  final String? cardHolderName;

  PaymentInfo({
    required this.method,
    this.cardNumber,
    this.cardHolderName,
  });

  Map<String, dynamic> toJson() {
    return {
      'method': method.toString().split('.').last,
      'cardNumber': cardNumber,
      'cardHolderName': cardHolderName,
    };
  }

  factory PaymentInfo.fromJson(Map<String, dynamic> json) {
    return PaymentInfo(
      method: PaymentMethod.values.firstWhere(
        (e) => e.toString().split('.').last == json['method'],
        orElse: () => PaymentMethod.cash,
      ),
      cardNumber: json['cardNumber'] as String?,
      cardHolderName: json['cardHolderName'] as String?,
    );
  }
}

enum PaymentMethod {
  cash,
  creditCard,
  debitCard,
}

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

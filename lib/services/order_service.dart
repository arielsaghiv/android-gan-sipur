import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/order.dart';

/// Service for submitting orders to Gan Sipur via FoodBox API
class OrderService {
  final String baseUrl;
  final String restaurantId;

  OrderService({
    this.baseUrl = 'https://gansipur.foodbox.co.il',
    this.restaurantId = 'gansipur',
  });

  /// Submits an order to the restaurant
  /// This method needs to be customized based on the actual FoodBox API
  Future<OrderSubmissionResult> submitOrder(Order order) async {
    try {
      // TODO: Replace with actual FoodBox API endpoint
      // This is a placeholder that needs to be updated after analyzing the website
      final uri = Uri.parse('$baseUrl/api/orders');

      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(order.toJson()),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return OrderSubmissionResult(
          success: true,
          orderId: data['orderId'] as String? ?? data['id'] as String?,
          message: 'הזמנה התקבלה בהצלחה!',
        );
      } else {
        return OrderSubmissionResult(
          success: false,
          error: 'שגיאה בשליחת ההזמנה: ${response.statusCode}',
        );
      }
    } catch (e) {
      print('Error submitting order: $e');
      return OrderSubmissionResult(
        success: false,
        error: 'שגיאת רשת: לא ניתן לשלוח את ההזמנה',
      );
    }
  }

  /// Validates order before submission
  String? validateOrder(Order order) {
    if (order.items.isEmpty) {
      return 'העגלה ריקה';
    }

    if (order.customerInfo.name.isEmpty) {
      return 'נא למלא שם מלא';
    }

    if (order.customerInfo.phone.isEmpty) {
      return 'נא למלא מספר טלפון';
    }

    if (order.customerInfo.address.isEmpty) {
      return 'נא למלא כתובת למשלוח';
    }

    if (order.customerInfo.city.isEmpty) {
      return 'נא למלא עיר';
    }

    // Validate phone number (Israeli format)
    final phonePattern = RegExp(r'^0[2-9]\d{7,8}$');
    if (!phonePattern.hasMatch(order.customerInfo.phone.replaceAll('-', ''))) {
      return 'מספר טלפון לא תקין';
    }

    // Validate credit card if payment method is card
    if (order.paymentInfo.method == PaymentMethod.creditCard ||
        order.paymentInfo.method == PaymentMethod.debitCard) {
      if (order.paymentInfo.cardNumber == null ||
          order.paymentInfo.cardNumber!.length < 4) {
        return 'פרטי כרטיס אשראי לא תקינים';
      }
    }

    return null; // Valid
  }

  /// Gets order status by ID
  Future<Order?> getOrderStatus(String orderId) async {
    try {
      final uri = Uri.parse('$baseUrl/api/orders/$orderId');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        return Order.fromJson(data);
      }
      return null;
    } catch (e) {
      print('Error getting order status: $e');
      return null;
    }
  }
}

/// Result of order submission
class OrderSubmissionResult {
  final bool success;
  final String? orderId;
  final String? message;
  final String? error;

  OrderSubmissionResult({
    required this.success,
    this.orderId,
    this.message,
    this.error,
  });
}

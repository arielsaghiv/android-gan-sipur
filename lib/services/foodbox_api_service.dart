import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/menu_item.dart';

/// Service for interacting with FoodBox API
/// This is a template that needs to be completed once API documentation is available
class FoodBoxApiService {
  final String apiKey;
  final String restaurantId;
  final String baseUrl;
  
  FoodBoxApiService({
    required this.apiKey,
    required this.restaurantId,
    this.baseUrl = 'https://api.foodbox.co.il/v1',
  });
  
  /// Fetches menu items from FoodBox API
  Future<List<MenuItem>> fetchMenu() async {
    final uri = Uri.parse('$baseUrl/restaurants/$restaurantId/menu');
    
    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Accept-Language': 'he',
        },
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return _parseMenuItems(data);
      } else if (response.statusCode == 401) {
        throw FoodBoxApiException(
          401,
          'Unauthorized: Invalid API key or expired token',
        );
      } else if (response.statusCode == 404) {
        throw FoodBoxApiException(
          404,
          'Restaurant not found: $restaurantId',
        );
      } else {
        throw FoodBoxApiException(
          response.statusCode,
          'Failed to fetch menu: ${response.body}',
        );
      }
    } on SocketException {
      throw FoodBoxApiException(0, 'No internet connection');
    } on http.ClientException catch (e) {
      throw FoodBoxApiException(0, 'Network error: $e');
    } catch (e) {
      if (e is FoodBoxApiException) rethrow;
      throw FoodBoxApiException(0, 'Unexpected error: $e');
    }
  }
  
  /// Parses menu items from API response
  /// TODO: Update this based on actual FoodBox API response structure
  List<MenuItem> _parseMenuItems(Map<String, dynamic> data) {
    // Expected structure (to be confirmed with actual API):
    // {
    //   "menu": {
    //     "categories": [
    //       {
    //         "id": "cat_001",
    //         "name": "סלטים",
    //         "items": [...]
    //       }
    //     ]
    //   }
    // }
    
    final List<MenuItem> allItems = [];
    
    // Try parsing as flat list
    if (data.containsKey('items')) {
      final List<dynamic> items = data['items'] as List<dynamic>;
      return items
          .map((json) => MenuItem.fromJson(json as Map<String, dynamic>))
          .toList();
    }
    
    // Try parsing as nested categories
    if (data.containsKey('menu')) {
      final menu = data['menu'] as Map<String, dynamic>;
      if (menu.containsKey('categories')) {
        final categories = menu['categories'] as List<dynamic>;
        for (final category in categories) {
          final categoryMap = category as Map<String, dynamic>;
          final categoryName = categoryMap['name'] as String;
          final items = categoryMap['items'] as List<dynamic>;
          
          for (final item in items) {
            final itemMap = item as Map<String, dynamic>;
            // Ensure category is set
            if (!itemMap.containsKey('category')) {
              itemMap['category'] = categoryName;
            }
            allItems.add(MenuItem.fromJson(itemMap));
          }
        }
      }
    }
    
    return allItems;
  }
  
  /// Checks if restaurant is currently open and accepting orders
  Future<bool> checkAvailability() async {
    final uri = Uri.parse('$baseUrl/restaurants/$restaurantId/status');
    
    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['isOpen'] as bool? ?? false;
      }
      return false;
    } catch (e) {
      print('Error checking availability: $e');
      return false;
    }
  }
  
  /// Gets restaurant information
  Future<Map<String, dynamic>?> getRestaurantInfo() async {
    final uri = Uri.parse('$baseUrl/restaurants/$restaurantId');
    
    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      print('Error getting restaurant info: $e');
      return null;
    }
  }
  
  /// Tests API connection and credentials
  Future<bool> testConnection() async {
    try {
      final info = await getRestaurantInfo();
      return info != null;
    } catch (e) {
      print('Connection test failed: $e');
      return false;
    }
  }
}

/// Exception thrown when FoodBox API request fails
class FoodBoxApiException implements Exception {
  final int statusCode;
  final String message;
  
  FoodBoxApiException(this.statusCode, this.message);
  
  @override
  String toString() => 'FoodBoxApiException($statusCode): $message';
  
  bool get isNetworkError => statusCode == 0;
  bool get isUnauthorized => statusCode == 401;
  bool get isNotFound => statusCode == 404;
  bool get isServerError => statusCode >= 500;
}

import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/menu_item.dart';
import '../utils/mock_data.dart';

/// Service for loading menu data from JSON file
/// This is used for manual menu management before API integration
class JsonMenuService {
  static const String _menuAssetPath = 'assets/data/menu.json';
  
  /// Loads menu items from JSON asset file
  /// Falls back to mock data if file is not found or parsing fails
  Future<List<MenuItem>> loadMenu() async {
    try {
      // Load JSON from assets
      final String jsonString = await rootBundle.loadString(_menuAssetPath);
      final Map<String, dynamic> data = jsonDecode(jsonString);
      
      // Validate JSON structure
      if (!data.containsKey('items')) {
        throw FormatException('Invalid menu JSON: missing "items" key');
      }
      
      // Parse items
      final List<dynamic> itemsJson = data['items'] as List<dynamic>;
      final items = itemsJson
          .map((json) => MenuItem.fromJson(json as Map<String, dynamic>))
          .toList();
      
      print('✅ Loaded ${items.length} menu items from JSON');
      return items;
    } catch (e) {
      // Asset not found or parsing error
      if (e.toString().contains('Unable to load asset')) {
        print('⚠️ Menu JSON file not found, using mock data: $e');
      } else {
        print('❌ Error loading menu from JSON, using mock data: $e');
      }
      return MockData.getMenuItems();
    }
  }
  
  /// Gets restaurant information from JSON file
  Future<Map<String, dynamic>?> getRestaurantInfo() async {
    try {
      final String jsonString = await rootBundle.loadString(_menuAssetPath);
      final Map<String, dynamic> data = jsonDecode(jsonString);
      return data['restaurant'] as Map<String, dynamic>?;
    } catch (e) {
      print('Error loading restaurant info: $e');
      return null;
    }
  }
  
  /// Gets categories from JSON file
  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final String jsonString = await rootBundle.loadString(_menuAssetPath);
      final Map<String, dynamic> data = jsonDecode(jsonString);
      
      if (data.containsKey('categories')) {
        return (data['categories'] as List<dynamic>)
            .cast<Map<String, dynamic>>();
      }
      return [];
    } catch (e) {
      print('Error loading categories: $e');
      return [];
    }
  }
  
  /// Gets the last update timestamp from JSON file
  Future<DateTime?> getLastUpdateTime() async {
    try {
      final String jsonString = await rootBundle.loadString(_menuAssetPath);
      final Map<String, dynamic> data = jsonDecode(jsonString);
      
      if (data.containsKey('lastUpdated')) {
        return DateTime.parse(data['lastUpdated'] as String);
      }
      return null;
    } catch (e) {
      print('Error getting last update time: $e');
      return null;
    }
  }
}

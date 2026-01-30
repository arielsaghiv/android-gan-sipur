import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/menu_item.dart';
import '../utils/mock_data.dart';
import 'foodbox_api_service.dart';
import 'json_menu_service.dart';

/// Unified menu service that handles multiple data sources with caching
/// Priority: API > Cached API > JSON > Cached JSON > Mock Data
class MenuService {
  final FoodBoxApiService? _apiService;
  final JsonMenuService _jsonService = JsonMenuService();
  
  static const String _cacheKey = 'cached_menu';
  static const String _cacheTimeKey = 'cached_menu_time';
  static const String _cacheSourceKey = 'cached_menu_source';
  static const Duration _cacheValidity = Duration(hours: 1);
  
  MenuService({FoodBoxApiService? apiService}) : _apiService = apiService;
  
  /// Gets menu items with intelligent fallback strategy
  /// - If API is configured: tries API → cached API → JSON → cached JSON → mock
  /// - If API is not configured: tries JSON → cached JSON → mock
  Future<List<MenuItem>> getMenu({bool forceRefresh = false}) async {
    if (_apiService != null) {
      return _getMenuFromApi(forceRefresh: forceRefresh);
    } else {
      return _getMenuFromJson(forceRefresh: forceRefresh);
    }
  }
  
  /// Attempts to get menu from API with fallback chain
  Future<List<MenuItem>> _getMenuFromApi({bool forceRefresh = false}) async {
    // Try cache first (if not forcing refresh)
    if (!forceRefresh) {
      final cachedMenu = await _getCachedMenu(source: 'api');
      if (cachedMenu != null) {
        print('✅ Using cached API menu (${cachedMenu.length} items)');
        return cachedMenu;
      }
    }
    
    try {
      // Fetch from API
      print('🔄 Fetching menu from FoodBox API...');
      final menu = await _apiService!.fetchMenu();
      print('✅ Fetched ${menu.length} items from API');
      
      // Cache the result
      await _cacheMenu(menu, source: 'api');
      return menu;
    } catch (e) {
      print('❌ API fetch failed: $e');
      
      // Fallback 1: Try expired cache
      final cachedMenu = await _getCachedMenu(source: 'api', ignoreExpiry: true);
      if (cachedMenu != null) {
        print('⚠️ Using expired API cache (${cachedMenu.length} items)');
        return cachedMenu;
      }
      
      // Fallback 2: Try JSON file
      return _getMenuFromJson();
    }
  }
  
  /// Gets menu from JSON file with caching
  Future<List<MenuItem>> _getMenuFromJson({bool forceRefresh = false}) async {
    // Try cache first (if not forcing refresh)
    if (!forceRefresh) {
      final cachedMenu = await _getCachedMenu(source: 'json');
      if (cachedMenu != null) {
        print('✅ Using cached JSON menu (${cachedMenu.length} items)');
        return cachedMenu;
      }
    }
    
    try {
      // Load from JSON file
      print('🔄 Loading menu from JSON file...');
      final menu = await _jsonService.loadMenu();
      print('✅ Loaded ${menu.length} items from JSON');
      
      // Cache the result
      await _cacheMenu(menu, source: 'json');
      return menu;
    } catch (e) {
      print('❌ JSON load failed: $e');
      
      // Fallback: Try expired cache
      final cachedMenu = await _getCachedMenu(source: 'json', ignoreExpiry: true);
      if (cachedMenu != null) {
        print('⚠️ Using expired JSON cache (${cachedMenu.length} items)');
        return cachedMenu;
      }
      
      // Last resort: mock data
      print('⚠️ Using mock data');
      return MockData.getMenuItems();
    }
  }
  
  /// Retrieves cached menu if available and valid
  Future<List<MenuItem>?> _getCachedMenu({
    required String source,
    bool ignoreExpiry = false,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheSource = prefs.getString(_cacheSourceKey);
      final cacheTime = prefs.getInt(_cacheTimeKey);
      final cacheData = prefs.getString(_cacheKey);
      
      // Check if cache exists and is from correct source
      if (cacheData == null || cacheTime == null || cacheSource != source) {
        return null;
      }
      
      // Check if cache is expired (unless ignoring expiry)
      if (!ignoreExpiry) {
        final age = DateTime.now().millisecondsSinceEpoch - cacheTime;
        if (age > _cacheValidity.inMilliseconds) {
          return null;
        }
      }
      
      // Parse cached data
      final List<dynamic> jsonList = jsonDecode(cacheData);
      return jsonList.map((json) => MenuItem.fromJson(json)).toList();
    } catch (e) {
      print('Error reading cache: $e');
      return null;
    }
  }
  
  /// Caches menu items to local storage
  Future<void> _cacheMenu(List<MenuItem> menu, {required String source}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = menu.map((item) => item.toJson()).toList();
      await prefs.setString(_cacheKey, jsonEncode(jsonList));
      await prefs.setInt(_cacheTimeKey, DateTime.now().millisecondsSinceEpoch);
      await prefs.setString(_cacheSourceKey, source);
      print('✅ Cached ${menu.length} items from $source');
    } catch (e) {
      print('Error caching menu: $e');
    }
  }
  
  /// Clears all cached menu data
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
    await prefs.remove(_cacheTimeKey);
    await prefs.remove(_cacheSourceKey);
    print('🗑️ Menu cache cleared');
  }
  
  /// Gets cache info for debugging
  Future<Map<String, dynamic>> getCacheInfo() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheTime = prefs.getInt(_cacheTimeKey);
      final cacheSource = prefs.getString(_cacheSourceKey);
      final cacheData = prefs.getString(_cacheKey);
      
      if (cacheTime == null || cacheData == null) {
        return {'cached': false};
      }
      
      final age = DateTime.now().millisecondsSinceEpoch - cacheTime;
      final ageMinutes = (age / 60000).round();
      final isExpired = age > _cacheValidity.inMilliseconds;
      
      final List<dynamic> jsonList = jsonDecode(cacheData);
      
      return {
        'cached': true,
        'source': cacheSource,
        'itemCount': jsonList.length,
        'ageMinutes': ageMinutes,
        'isExpired': isExpired,
        'cachedAt': DateTime.fromMillisecondsSinceEpoch(cacheTime).toIso8601String(),
      };
    } catch (e) {
      return {'cached': false, 'error': e.toString()};
    }
  }
  
  /// Tests if API service is available and working
  Future<bool> testApiConnection() async {
    if (_apiService == null) return false;
    
    try {
      return await _apiService!.testConnection();
    } catch (e) {
      print('API connection test failed: $e');
      return false;
    }
  }
  
  /// Gets restaurant information
  Future<Map<String, dynamic>?> getRestaurantInfo() async {
    // Try API first
    if (_apiService != null) {
      try {
        final info = await _apiService!.getRestaurantInfo();
        if (info != null) return info;
      } catch (e) {
        print('Failed to get restaurant info from API: $e');
      }
    }
    
    // Fallback to JSON
    return _jsonService.getRestaurantInfo();
  }
  
  /// Checks if restaurant is open (only works with API)
  Future<bool> isRestaurantOpen() async {
    if (_apiService == null) return true; // Assume open if no API
    
    try {
      return await _apiService!.checkAvailability();
    } catch (e) {
      print('Failed to check availability: $e');
      return true; // Default to open on error
    }
  }
}

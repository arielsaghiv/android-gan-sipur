# Gan Sipur Menu Integration - Quick Start Guide

## TL;DR

**The Gan Sipur website is protected by Akamai CDN and blocks automated access. You need to work with the restaurant owner to get menu data.**

## Three Integration Options

### ⭐ Option 1: FoodBox API (RECOMMENDED)
**Best for:** Long-term, automated solution  
**Timeline:** 2-3 weeks  
**Effort:** Medium  
**Maintenance:** Low  

**Steps:**
1. Contact Gan Sipur restaurant management
2. Request FoodBox API credentials
3. Implement `lib/services/foodbox_api_service.dart`
4. Replace mock data with API calls

### ✅ Option 2: Manual Menu (QUICK START)
**Best for:** Immediate launch  
**Timeline:** 1 week  
**Effort:** Low  
**Maintenance:** Medium (manual updates)  

**Steps:**
1. Get menu from restaurant (Excel/PDF)
2. Convert to JSON format
3. Place in `assets/data/menu.json`
4. Load in app startup

### ❌ Option 3: Web Scraping (NOT RECOMMENDED)
**Status:** BLOCKED by Akamai CDN  
**Issues:** Legal concerns, unreliable, high maintenance  
**Recommendation:** Don't do this

---

## Implementation Samples

### Sample 1: Manual Menu JSON Structure

**File:** `assets/data/menu.json`
```json
{
  "version": "1.0",
  "lastUpdated": "2026-01-30T10:00:00Z",
  "restaurant": {
    "id": "gan-sipur",
    "name": "גן ספיר",
    "phone": "+972-XX-XXXXXXX",
    "address": "רחוב הדוגמה 123, תל אביב"
  },
  "categories": [
    {
      "id": "salads",
      "name": "סלטים",
      "displayOrder": 1
    },
    {
      "id": "mains",
      "name": "מנות עיקריות",
      "displayOrder": 2
    }
  ],
  "items": [
    {
      "id": "item-001",
      "name": "סלט ירוק",
      "description": "סלט עלים טריים עם עגבניות שרי, מלפפון ובצל סגול",
      "price": 32.0,
      "category": "salads",
      "imageUrl": "assets/images/menu/salad-001.jpg",
      "isAvailable": true,
      "allergens": []
    },
    {
      "id": "item-002",
      "name": "סלט יווני",
      "description": "עגבניות, מלפפון, בצל, גבינת פטה, זיתים ושמן זית",
      "price": 38.0,
      "category": "salads",
      "imageUrl": "assets/images/menu/salad-002.jpg",
      "isAvailable": true,
      "allergens": ["חלב"]
    }
  ]
}
```

### Sample 2: Load JSON Menu

**File:** `lib/services/json_menu_service.dart`
```dart
import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/menu_item.dart';

class JsonMenuService {
  Future<List<MenuItem>> loadMenu() async {
    try {
      // Load JSON from assets
      final String jsonString = await rootBundle.loadString('assets/data/menu.json');
      final Map<String, dynamic> data = jsonDecode(jsonString);
      
      // Parse items
      final List<dynamic> itemsJson = data['items'] as List<dynamic>;
      return itemsJson.map((json) => MenuItem.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      print('Error loading menu: $e');
      // Fallback to mock data
      return MockData.getMenuItems();
    }
  }
}
```

### Sample 3: FoodBox API Service (Template)

**File:** `lib/services/foodbox_api_service.dart`
```dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/menu_item.dart';

class FoodBoxApiService {
  final String apiKey;
  final String restaurantId;
  static const String baseUrl = 'https://api.foodbox.co.il/v1';
  
  FoodBoxApiService({
    required this.apiKey,
    required this.restaurantId,
  });
  
  Future<List<MenuItem>> fetchMenu() async {
    final uri = Uri.parse('$baseUrl/restaurants/$restaurantId/menu');
    
    try {
      final response = await http.get(
        uri,
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return _parseMenuItems(data);
      } else {
        throw FoodBoxApiException(
          response.statusCode,
          'Failed to fetch menu: ${response.body}',
        );
      }
    } catch (e) {
      print('FoodBox API Error: $e');
      rethrow;
    }
  }
  
  List<MenuItem> _parseMenuItems(Map<String, dynamic> data) {
    // TODO: Implement based on actual FoodBox API response structure
    final List<dynamic> items = data['items'] ?? [];
    return items.map((json) => MenuItem.fromJson(json)).toList();
  }
  
  Future<bool> checkAvailability() async {
    // Check if restaurant is open and accepting orders
    final uri = Uri.parse('$baseUrl/restaurants/$restaurantId/status');
    final response = await http.get(uri, headers: {
      'Authorization': 'Bearer $apiKey',
    });
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['isOpen'] as bool? ?? false;
    }
    return false;
  }
}

class FoodBoxApiException implements Exception {
  final int statusCode;
  final String message;
  
  FoodBoxApiException(this.statusCode, this.message);
  
  @override
  String toString() => 'FoodBoxApiException($statusCode): $message';
}
```

### Sample 4: Menu Service with Caching

**File:** `lib/services/menu_service.dart`
```dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/menu_item.dart';
import 'foodbox_api_service.dart';
import 'json_menu_service.dart';

class MenuService {
  final FoodBoxApiService? _apiService;
  final JsonMenuService _jsonService = JsonMenuService();
  static const String _cacheKey = 'cached_menu';
  static const String _cacheTimeKey = 'cached_menu_time';
  static const Duration _cacheValidity = Duration(hours: 1);
  
  MenuService({FoodBoxApiService? apiService}) : _apiService = apiService;
  
  Future<List<MenuItem>> getMenu({bool forceRefresh = false}) async {
    if (_apiService != null) {
      return _getMenuFromApi(forceRefresh: forceRefresh);
    } else {
      return _jsonService.loadMenu();
    }
  }
  
  Future<List<MenuItem>> _getMenuFromApi({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      // Try cache first
      final cachedMenu = await _getCachedMenu();
      if (cachedMenu != null) {
        return cachedMenu;
      }
    }
    
    try {
      // Fetch from API
      final menu = await _apiService!.fetchMenu();
      await _cacheMenu(menu);
      return menu;
    } catch (e) {
      print('Failed to fetch menu from API: $e');
      
      // Try cached data even if expired
      final cachedMenu = await _getCachedMenu(ignoreExpiry: true);
      if (cachedMenu != null) {
        return cachedMenu;
      }
      
      // Last resort: use JSON fallback
      return _jsonService.loadMenu();
    }
  }
  
  Future<List<MenuItem>?> _getCachedMenu({bool ignoreExpiry = false}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheTime = prefs.getInt(_cacheTimeKey);
      final cacheData = prefs.getString(_cacheKey);
      
      if (cacheData == null || cacheTime == null) {
        return null;
      }
      
      if (!ignoreExpiry) {
        final age = DateTime.now().millisecondsSinceEpoch - cacheTime;
        if (age > _cacheValidity.inMilliseconds) {
          return null; // Cache expired
        }
      }
      
      final List<dynamic> jsonList = jsonDecode(cacheData);
      return jsonList.map((json) => MenuItem.fromJson(json)).toList();
    } catch (e) {
      print('Error reading cache: $e');
      return null;
    }
  }
  
  Future<void> _cacheMenu(List<MenuItem> menu) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = menu.map((item) => item.toJson()).toList();
      await prefs.setString(_cacheKey, jsonEncode(jsonList));
      await prefs.setInt(_cacheTimeKey, DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      print('Error caching menu: $e');
    }
  }
  
  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
    await prefs.remove(_cacheTimeKey);
  }
}
```

---

## Action Plan

### Week 1: Manual Menu Setup
1. ✅ Get actual menu from restaurant (prices, descriptions, allergens)
2. ✅ Create `assets/data/menu.json` with real data
3. ✅ Implement `JsonMenuService` to load the file
4. ✅ Update `MenuProvider` to use the service
5. ✅ Get menu item images (or use placeholders)

### Weeks 2-3: API Integration (if available)
1. 📧 Contact restaurant for API access
2. 📚 Review FoodBox API documentation
3. 🔑 Get API credentials (key, restaurant ID)
4. 💻 Implement `FoodBoxApiService`
5. 🧪 Test with staging/production data
6. 🚀 Deploy to production

### Ongoing: Maintenance
- 🔄 Update menu JSON when restaurant changes menu
- 📊 Monitor API errors (if using API)
- 🖼️ Add new images as needed
- ⚡ Optimize caching strategy

---

## Configuration

### pubspec.yaml
```yaml
dependencies:
  http: ^1.1.0
  shared_preferences: ^2.2.0
  cached_network_image: ^3.2.0

flutter:
  assets:
    - assets/data/menu.json
    - assets/images/menu/
    - assets/images/placeholder-food.png
```

### Environment Variables (.env)
```env
FOODBOX_API_KEY=your_api_key_here
FOODBOX_RESTAURANT_ID=gan-sipur
FOODBOX_API_URL=https://api.foodbox.co.il/v1
```

---

## Testing

### Test Menu Service
```dart
void main() {
  test('Load menu from JSON', () async {
    final service = JsonMenuService();
    final menu = await service.loadMenu();
    
    expect(menu, isNotEmpty);
    expect(menu.first.name, isNotNull);
    expect(menu.first.price, greaterThan(0));
  });
  
  test('Load menu from API with cache fallback', () async {
    final apiService = FoodBoxApiService(
      apiKey: 'test_key',
      restaurantId: 'gan-sipur',
    );
    final menuService = MenuService(apiService: apiService);
    
    final menu = await menuService.getMenu();
    expect(menu, isNotEmpty);
  });
}
```

---

## FAQ

**Q: Can we scrape the website?**  
A: No, it's blocked by Akamai CDN and would violate terms of service.

**Q: How often does the menu change?**  
A: Ask the restaurant. Typically: daily specials change daily, regular menu changes weekly/monthly.

**Q: What if API access costs money?**  
A: Start with manual JSON method, negotiate API access as partnership develops.

**Q: How do we handle menu images?**  
A: Option 1: Restaurant provides images. Option 2: Professional food photography. Option 3: Use placeholders initially.

**Q: What about ordering functionality?**  
A: Phase 1 is menu display only. Ordering requires deeper FoodBox integration or separate payment system.

**Q: Can users customize items (extras, no onions, etc.)?**  
A: Requires extending MenuItem model with modifiers (see main analysis doc).

---

## Support Contacts

**Technical Questions:**
- Check `/docs/GAN_SIPUR_MENU_INTEGRATION_ANALYSIS.md`
- Review FoodBox documentation (when available)

**Business Questions:**
- Contact Gan Sipur restaurant management
- Discuss partnership terms
- Clarify data ownership and usage rights

---

**Last Updated:** January 30, 2026

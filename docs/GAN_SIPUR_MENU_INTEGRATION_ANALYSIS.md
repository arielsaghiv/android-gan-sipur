# Gan Sipur Menu Integration Analysis

**Date:** January 30, 2026  
**Website:** https://gansipur.foodbox.co.il/shop/  
**Platform:** FoodBox by Amazing Food  
**Status:** Access Protected (Akamai CDN)

---

## Executive Summary

The Gan Sipur website is hosted on the **FoodBox** platform (Amazing Food), which provides ordering systems for restaurant chains in Israel. Direct automated access to the website is blocked by **Akamai CDN protection** (403 Forbidden), preventing standard web scraping approaches.

### Key Findings:
- ✅ **Platform Identified:** FoodBox/Amazing Food ordering platform
- ❌ **Direct Scraping:** Blocked by Akamai CDN (403 errors)
- ⚠️ **API Access:** Requires investigation with restaurant owner
- ✅ **Current App Model:** Well-structured MenuItem model ready for integration

---

## 1. Website Analysis

### 1.1 Infrastructure
```
Platform: FoodBox (foodbox.co.il)
CDN: Akamai
Protection: Anti-bot/scraping protection
Response: HTTP 403 Forbidden
```

### 1.2 Access Restrictions
The website implements multiple layers of protection:
- **Akamai CDN** with bot detection
- **User-agent filtering**
- **Request fingerprinting**
- **IP reputation checks**

### 1.3 Platform Features
FoodBox is a comprehensive restaurant ordering platform offering:
- Online ordering websites (mobile-first design)
- Call center software
- Dashboard for reporting
- Kiosk systems
- Multi-branch management
- Integration with POS systems

---

## 2. Current App Data Model

### 2.1 MenuItem Structure (lib/models/menu_item.dart)
```dart
class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? imageUrl;
  final bool isAvailable;
  final List<String> allergens;
}
```

### 2.2 Current Mock Data (lib/utils/mock_data.dart)
The app currently uses Hebrew mock data with categories:
- **סלטים** (Salads)
- **מנות עיקריות** (Main Courses)
- Other categories

Example:
```dart
MenuItem(
  id: '1',
  name: 'סלט ירוק',
  description: 'סלט עלים טריים עם עגבניות שרי, מלפפון ובצל סגול',
  price: 32.0,
  category: 'סלטים',
  imageUrl: null,
  allergens: [],
)
```

---

## 3. Integration Options

### Option A: FoodBox API Integration ⭐ **RECOMMENDED**

**Approach:** Work with restaurant owner to access FoodBox platform API

**Pros:**
- ✅ Official, stable data source
- ✅ Real-time menu updates
- ✅ Proper authentication/authorization
- ✅ Access to all features (availability, modifiers, etc.)
- ✅ Legal and compliant
- ✅ No breaking when website changes
- ✅ May include order placement API

**Cons:**
- ⏳ Requires coordination with Gan Sipur management
- 💰 May require API access fees/partnership
- 📋 Documentation may be in Hebrew only

**Implementation Steps:**
1. Contact Gan Sipur restaurant management
2. Request FoodBox API credentials/documentation
3. Review API endpoints and authentication
4. Implement API service in app
5. Map API responses to MenuItem model
6. Add error handling and caching

**Estimated Timeline:** 2-3 weeks (including restaurant coordination)

---

### Option B: Manual Menu Management

**Approach:** Restaurant owner provides menu data directly

**Pros:**
- ✅ Simple implementation
- ✅ Full control over data format
- ✅ No technical restrictions
- ✅ Can start immediately

**Cons:**
- ❌ Manual updates required
- ❌ No real-time synchronization
- ❌ Potential for outdated data
- ❌ Extra work for restaurant staff

**Implementation:**
1. Create admin panel or spreadsheet template
2. Restaurant provides menu in structured format
3. Convert to JSON
4. Load into app (bundled or from server)
5. Update periodically

**Data Format:**
```json
{
  "categories": [
    {
      "id": "salads",
      "name": "סלטים",
      "displayOrder": 1
    }
  ],
  "items": [
    {
      "id": "salad-001",
      "name": "סלט ירוק",
      "description": "סלט עלים טריים עם עגבניות שרי, מלפפון ובצל סגול",
      "price": 32.0,
      "category": "salads",
      "imageUrl": "https://example.com/images/green-salad.jpg",
      "isAvailable": true,
      "allergens": []
    }
  ]
}
```

**Estimated Timeline:** 1 week

---

### Option C: Browser-Based Scraping (Last Resort)

**Approach:** Use headless browser with anti-detection measures

**Pros:**
- 🔧 Technical solution without partnership

**Cons:**
- ❌ Blocked by Akamai protection
- ❌ Fragile (breaks when website changes)
- ⚖️ Potential legal/TOS issues
- 💻 Requires significant infrastructure (proxies, browsers)
- 🐌 Slow and resource-intensive
- ❌ May violate website terms of service

**NOT RECOMMENDED** due to:
- Active bot protection
- Legal concerns
- Maintenance burden
- Unreliability

---

## 4. Recommended Implementation Strategy

### Phase 1: Immediate (Week 1)
**Use Manual Menu Management**
- Continue with enhanced mock data
- Create structured JSON menu file
- Work with restaurant to get accurate menu data
- Include real images

### Phase 2: Partnership (Weeks 2-4)
**Negotiate API Access**
- Contact Gan Sipur management
- Request FoodBox platform API access
- Review technical documentation
- Discuss integration possibilities

### Phase 3: Integration (Weeks 5-7)
**Implement API Integration**
- Create FoodBox API service layer
- Implement authentication
- Map API data to MenuItem model
- Add caching and error handling
- Test with real data

### Phase 4: Production (Week 8+)
**Deploy and Monitor**
- Switch from mock data to live API
- Monitor for errors
- Implement fallback mechanisms
- Gather user feedback

---

## 5. Data Mapping Strategy

### 5.1 Expected FoodBox API Response Structure
```json
{
  "restaurant": {
    "id": "gan-sipur",
    "name": "גן ספיר",
    "isOpen": true,
    "deliveryTime": "45-60 min"
  },
  "menu": {
    "categories": [
      {
        "id": "cat_001",
        "name": "סלטים",
        "displayOrder": 1,
        "items": [
          {
            "id": "item_001",
            "name": "סלט ירוק",
            "description": "סלט עלים טריים עם עגבניות שרי",
            "price": 32.00,
            "imageUrl": "https://cdn.foodbox.co.il/gansipur/salad-001.jpg",
            "isAvailable": true,
            "allergens": [],
            "modifiers": [
              {
                "id": "mod_001",
                "name": "תוספות",
                "type": "optional",
                "options": [
                  {
                    "id": "opt_001",
                    "name": "גבינת פטה",
                    "price": 5.0
                  }
                ]
              }
            ]
          }
        ]
      }
    ]
  }
}
```

### 5.2 Mapping to MenuItem Model
```dart
factory MenuItem.fromFoodBoxApi(Map<String, dynamic> json) {
  return MenuItem(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    price: (json['price'] as num).toDouble(),
    category: json['category'] as String,
    imageUrl: json['imageUrl'] as String?,
    isAvailable: json['isAvailable'] as bool? ?? true,
    allergens: (json['allergens'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList() ?? [],
  );
}
```

### 5.3 Enhanced Model Considerations
For full feature parity with FoodBox, consider extending MenuItem model:
```dart
class MenuItem {
  // Existing fields...
  
  // Additional fields for full integration:
  final List<MenuItemModifier>? modifiers;
  final int? preparationTime; // in minutes
  final Map<String, String>? nutritionalInfo;
  final bool isFeatured;
  final int displayOrder;
  final DateTime? availableFrom;
  final DateTime? availableUntil;
}

class MenuItemModifier {
  final String id;
  final String name;
  final ModifierType type; // required, optional, choice
  final List<ModifierOption> options;
  final int? minSelections;
  final int? maxSelections;
}

class ModifierOption {
  final String id;
  final String name;
  final double priceAdjustment;
  final bool isDefault;
}
```

---

## 6. Image Handling

### 6.1 Expected Image Sources
FoodBox likely uses CDN for images:
- Format: JPEG/WebP optimized
- Paths: `https://cdn.foodbox.co.il/gansipur/[item-id].jpg`
- Sizes: Multiple sizes for responsive design
- Fallback: Default placeholder images

### 6.2 App Implementation
```dart
class MenuItemImage extends StatelessWidget {
  final String? imageUrl;
  
  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      return Image.asset('assets/images/placeholder-food.png');
    }
    
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => 
        Image.asset('assets/images/placeholder-food.png'),
      fit: BoxFit.cover,
      cacheKey: imageUrl,
    );
  }
}
```

---

## 7. Authentication & Security

### 7.1 API Authentication
FoodBox API likely uses:
- API Key authentication
- OAuth 2.0 (for partner integrations)
- Rate limiting
- IP whitelisting (optional)

### 7.2 Implementation
```dart
class FoodBoxApiService {
  final String apiKey;
  final String baseUrl = 'https://api.foodbox.co.il/v1';
  
  Future<Map<String, dynamic>> getMenu(String restaurantId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/restaurants/$restaurantId/menu'),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw FoodBoxApiException(response.statusCode, response.body);
    }
  }
}
```

---

## 8. Caching Strategy

### 8.1 Menu Data Caching
```dart
class MenuCacheService {
  static const Duration cacheValidity = Duration(hours: 1);
  
  Future<List<MenuItem>> getCachedMenu() async {
    // Check cache age
    final lastUpdate = await _getLastUpdateTime();
    final cacheAge = DateTime.now().difference(lastUpdate);
    
    if (cacheAge < cacheValidity) {
      // Return cached data
      return _loadFromCache();
    } else {
      // Fetch fresh data
      final freshMenu = await _fetchFromApi();
      await _saveToCache(freshMenu);
      return freshMenu;
    }
  }
}
```

### 8.2 Image Caching
Use `cached_network_image` package (already in pubspec):
```yaml
dependencies:
  cached_network_image: ^3.2.0
```

---

## 9. Error Handling & Fallbacks

### 9.1 Network Errors
```dart
class MenuService {
  Future<List<MenuItem>> getMenu() async {
    try {
      // Try API
      return await _apiService.fetchMenu();
    } on SocketException {
      // No internet - use cache
      return await _cacheService.getCachedMenu();
    } on FoodBoxApiException catch (e) {
      if (e.statusCode == 503) {
        // Service unavailable - use cache
        return await _cacheService.getCachedMenu();
      }
      rethrow;
    } catch (e) {
      // Unknown error - try cache
      try {
        return await _cacheService.getCachedMenu();
      } catch (_) {
        // No cache available - use bundled fallback
        return MockData.getMenuItems();
      }
    }
  }
}
```

---

## 10. Next Steps & Action Items

### Immediate Actions:
1. **Contact Gan Sipur Management**
   - [ ] Request meeting to discuss app integration
   - [ ] Ask about FoodBox API access
   - [ ] Discuss menu data format preferences
   - [ ] Request menu images

2. **Enhance Current Mock Data**
   - [ ] Get accurate menu from restaurant
   - [ ] Add real prices
   - [ ] Include allergen information
   - [ ] Obtain menu item images
   - [ ] Create structured JSON file

3. **Technical Preparation**
   - [ ] Research FoodBox API documentation
   - [ ] Design API service architecture
   - [ ] Implement caching layer
   - [ ] Create data migration utilities

### Short-term (2-4 weeks):
4. **Partnership Establishment**
   - [ ] Formalize relationship with Gan Sipur
   - [ ] Obtain API credentials
   - [ ] Review API documentation
   - [ ] Set up development/staging environment

5. **Implementation**
   - [ ] Create FoodBox API service
   - [ ] Implement authentication
   - [ ] Map API responses to models
   - [ ] Add error handling
   - [ ] Test with real data

### Medium-term (1-2 months):
6. **Testing & Deployment**
   - [ ] Integration testing
   - [ ] User acceptance testing
   - [ ] Performance optimization
   - [ ] Production deployment

7. **Monitoring & Maintenance**
   - [ ] Set up error tracking
   - [ ] Monitor API performance
   - [ ] Gather user feedback
   - [ ] Plan for menu updates

---

## 11. Legal & Compliance Considerations

### 11.1 Data Usage
- ✅ Official partnership with restaurant owner
- ✅ Proper API credentials and authorization
- ✅ Respect rate limits and TOS
- ❌ Avoid unauthorized scraping

### 11.2 Restaurant Relationship
- Get written permission for menu data usage
- Clarify who owns the menu content
- Discuss revenue sharing (if applicable)
- Define responsibilities for menu updates

### 11.3 User Privacy
- Comply with Israeli privacy laws
- Handle user data securely
- If orders are placed through the app, ensure secure payment processing

---

## 12. Cost Estimation

### Development Costs:
- Manual menu management: **1 week dev time**
- API integration: **2-3 weeks dev time**
- Testing & refinement: **1 week**

### Ongoing Costs:
- API access fees: **TBD** (negotiate with FoodBox/Gan Sipur)
- Server costs (if caching): **~$10-50/month**
- Image CDN: **Included with FoodBox or ~$20/month**
- Maintenance: **~5 hours/month**

### Partnership Costs:
- Revenue sharing: **TBD** (if app takes orders)
- Marketing support: **TBD**
- Technical support: **TBD**

---

## 13. Success Metrics

### Technical Metrics:
- API response time < 500ms
- Cache hit rate > 80%
- Menu data freshness < 1 hour
- Image load success rate > 95%
- Zero data synchronization errors

### Business Metrics:
- User satisfaction with menu accuracy
- Order conversion rate
- App engagement time
- Menu browsing behavior
- Feature requests from users

---

## Conclusion

The **recommended approach** is to:

1. **Start with manual menu management** to launch quickly
2. **Simultaneously pursue FoodBox API partnership** for long-term solution
3. **Avoid web scraping** due to technical blocks and legal concerns

This strategy allows the app to launch with accurate menu data while working toward a robust, automated integration with the restaurant's ordering platform.

The current MenuItem model is well-designed and ready for integration. Minor enhancements may be needed to support advanced features like modifiers/extras if full ordering capability is desired.

---

## Contact Information

**FoodBox Platform:**
- Website: https://foodbox.co.il
- Phone: 02-9968889
- Email: [Request from restaurant owner]

**Gan Sipur Restaurant:**
- Website: https://gansipur.foodbox.co.il
- Contact: [Get from restaurant owner]
- Menu Data Contact: [TBD]

---

**Document Version:** 1.0  
**Last Updated:** January 30, 2026  
**Author:** Product Manager & Developer Agent  
**Status:** Analysis Complete - Pending Restaurant Contact

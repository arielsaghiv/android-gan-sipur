# Quality Assurance & Testing Strategy
# Android Gan Sipur Food Ordering App

**Version:** 1.0  
**Last Updated:** January 2025  
**Owner:** QA Team Lead  
**Status:** Active

---

## Table of Contents

1. [Testing Pyramid](#1-testing-pyramid)
2. [Feature-Specific Test Plans](#2-feature-specific-test-plans)
3. [Security Testing](#3-security-testing)
4. [Performance Testing](#4-performance-testing)
5. [Compatibility Testing](#5-compatibility-testing)
6. [Critical Path Test Cases](#6-critical-path-test-cases)
7. [Bug Reporting](#7-bug-reporting)
8. [Pre-Release Checklist](#8-pre-release-checklist)

---

## 1. Testing Pyramid

### 1.1 Unit Tests (70% of all tests)

**Coverage Targets:**
- **Overall Code Coverage:** 80% minimum
- **Business Logic:** 95% minimum
- **Utilities/Helpers:** 90% minimum
- **Data Models:** 85% minimum

**What to Test:**

#### Data Layer
- [ ] Order model validation and transformations
- [ ] Menu item price calculations with options
- [ ] Location distance calculations (haversine formula)
- [ ] DateTime parsing for opening hours (timezone handling)
- [ ] Order status state transitions
- [ ] Payment token generation and validation
- [ ] Cache expiration logic
- [ ] Data serialization/deserialization

#### Business Logic
- [ ] Reorder validation (price changes, availability)
- [ ] Opening hours calculation (current status, next opening)
- [ ] Special hours override logic (holidays)
- [ ] Order total calculations (subtotal, fees, discounts)
- [ ] Location sorting by distance
- [ ] Address validation (required fields)
- [ ] Phone number formatting (Israeli format)
- [ ] Email validation

#### API Client Layer
- [ ] Request header construction
- [ ] JWT token refresh logic
- [ ] Error response parsing
- [ ] Rate limit handling
- [ ] Retry logic with exponential backoff
- [ ] Network timeout handling
- [ ] Request/response interceptors

**Testing Framework:** JUnit 5 + MockK  
**Mocking Strategy:** Mock external dependencies (API, database, GPS)  
**Execution:** Every commit (CI/CD pipeline)

---

### 1.2 Widget Tests (20% of all tests)

**Key UI Components to Test:**

#### Location Components
- [ ] LocationCard displays correct distance and status
- [ ] Location list sorts by distance correctly
- [ ] "Get Directions" button launches Maps app
- [ ] Empty state when no locations available
- [ ] Loading state during API fetch

#### Menu Components
- [ ] MenuItem card displays name, price, image
- [ ] Category tabs filter menu correctly
- [ ] Search filters menu items in real-time
- [ ] "Add to Cart" button updates cart count
- [ ] Dietary filter chips work correctly

#### Order History
- [ ] OrderCard displays correct order details
- [ ] Order status badge shows correct color/text
- [ ] "Reorder" button enabled only for valid orders
- [ ] Empty state for new users
- [ ] Pagination loads more orders

#### Opening Hours
- [ ] OpeningHoursWidget shows current day highlighted
- [ ] "Open" / "Closed" status correct for current time
- [ ] Special hours displayed with reason
- [ ] Timezone-aware display
- [ ] "Opens at" / "Closes at" messages

#### Payment
- [ ] CreditCardForm validates card number
- [ ] Expiry date validation (not in past)
- [ ] CVV field masked correctly
- [ ] Saved card displays last 4 digits only
- [ ] Payment method selection updates UI

**Testing Framework:** Espresso / Compose UI Testing  
**Execution:** Every PR, nightly builds

---

### 1.3 Integration Tests (10% of all tests)

**Critical User Flows:**

#### Flow 1: First-Time Order
1. Launch app → request location permission → grant
2. See nearest location → tap location
3. View opening hours → verify open
4. Browse menu → add item to cart
5. View cart → proceed to checkout
6. Enter delivery address
7. Add payment method
8. Place order
9. Verify order confirmation screen

**Expected Duration:** 2-3 minutes  
**Test Data:** Mock API with staging data

#### Flow 2: Quick Reorder
1. Login with existing user
2. Navigate to Order History
3. Tap most recent order
4. Tap "Reorder"
5. Verify items added to cart with price warnings (if any)
6. Complete checkout
7. Verify order placed

**Expected Duration:** 30 seconds  
**Test Data:** User with order history

#### Flow 3: Location Switching
1. User at Location A
2. Browse menu, add items to cart
3. Change location to Location B
4. Verify cart cleared/warning shown
5. Browse Location B menu
6. Complete order at Location B

**Expected Duration:** 1 minute

#### Flow 4: Payment Failure Recovery
1. Add items to cart
2. Proceed to checkout
3. Simulate payment failure
4. Verify error message
5. Retry with different payment method
6. Verify order completes

**Testing Framework:** Appium or Espresso for end-to-end  
**Execution:** Before releases, weekly on staging

---

### 1.4 Manual Testing Scenarios

**Weekly Exploratory Testing Sessions (2 hours):**
- Test on different devices (high-end, low-end)
- Test with poor network conditions
- Test accessibility features (TalkBack, large fonts)
- Test with different languages (Hebrew, English)
- Test edge cases not covered by automation

**Scenarios:**
- Order during peak hours (high load simulation)
- GPS signal loss mid-session
- App backgrounding during checkout
- Multiple payment retries
- Special character handling in addresses
- RTL text rendering (Hebrew)

---

## 2. Feature-Specific Test Plans

### 2.1 Location Services

#### GPS & Permissions
- [ ] **First Launch:** Permission prompt appears
- [ ] **Permission Granted:** Nearest location displayed within 3 seconds
- [ ] **Permission Denied:** Manual location picker shown
- [ ] **Permission Revoked:** App gracefully degrades to manual mode
- [ ] **No GPS Signal:** Shows "Unable to detect location" message
- [ ] **Mock Location Detection:** Warn if mock location detected (testing)

#### Distance Calculation
- [ ] **Accuracy:** Distance matches Google Maps ±5%
- [ ] **Edge Cases:**
  - User exactly at restaurant location (0.0 km)
  - User > 100km away (show message)
  - Multiple locations at same distance (alphabetical sort)
- [ ] **Performance:** Calculate distance for 50 locations < 100ms

#### Map Integration
- [ ] **Open Maps:** Tapping "Get Directions" opens Google Maps
- [ ] **Correct Coordinates:** Destination matches location
- [ ] **Fallback:** If Maps not installed, show web URL
- [ ] **Deep Link:** Properly formatted maps:// URL

**Test Data:**
```
Mock Locations:
- Tel Aviv Rothschild: 32.0663, 34.7746
- Jerusalem Center: 31.7764, 35.2269
- Haifa Port: 32.8192, 34.9983

Test User Positions:
- Near TLV: 32.0700, 34.7800 (0.5 km away)
- Midpoint: 32.4000, 35.0000 (50 km from all)
- Very Far: 29.5500, 34.9500 (200 km away)
```

---

### 2.2 Opening Hours

#### Timezone Handling
- [ ] **Asia/Jerusalem:** All times displayed in local time
- [ ] **DST Transitions:** Correctly handles spring/fall time changes
- [ ] **Edge Case:** Order placed 1 minute before DST change
- [ ] **Server Time:** UTC timestamps converted correctly
- [ ] **Device Time Wrong:** Use server time, not device time

**Test Cases:**
```
Scenario: DST Spring Forward (3/29/2025 2:00 AM → 3:00 AM)
- User tries to order at 2:30 AM (non-existent time)
- Expected: Show as closed or next available time

Scenario: DST Fall Back (10/26/2025 2:00 AM → 1:00 AM) 
- Restaurant hours: 11:00 AM - 10:00 PM
- User at 1:30 AM (first occurrence)
- Expected: Show as closed until 11:00 AM
```

#### Date Edge Cases
- [ ] **Midnight Crossing:** Restaurant open until 1:00 AM (next day)
- [ ] **Sabbath:** Friday closing at 3:00 PM, Saturday closed all day
- [ ] **Holidays:** Special hours override regular hours
- [ ] **Week Transitions:** Sunday opening after Saturday closure
- [ ] **Month End:** Hours on 28/29/30/31st + 1st of month

**Test Matrix:**
| Day | Regular Hours | Special Hours | Expected Display |
|-----|---------------|---------------|------------------|
| Friday | 11:00-15:00 | None | "Open until 3:00 PM" |
| Saturday | Closed | None | "Closed - Opens Sun 11:00 AM" |
| Passover | 11:00-22:00 | Closed | "Closed - Holiday" |
| Thursday | 11:00-23:00 | Extended 11:00-01:00 | "Open until 1:00 AM" |

#### Current Status Logic
- [ ] **Open Now:** Green badge, "Open until X:XX PM"
- [ ] **Closed Now:** Red badge, "Opens at X:XX AM"
- [ ] **Closing Soon:** Yellow badge if < 30 min, "Closing soon at X:XX"
- [ ] **Opens Soon:** Blue badge if < 60 min, "Opens in X minutes"
- [ ] **All Day Closed:** "Closed today - Opens tomorrow"

---

### 2.3 Order History

#### Data Persistence
- [ ] **Local Cache:** Orders cached for offline viewing
- [ ] **Cache Expiry:** Refresh on app launch if > 1 hour old
- [ ] **Sync on Network:** Auto-refresh when connection restored
- [ ] **Cache Invalidation:** Clear after logout
- [ ] **Partial Sync:** Handle interrupted syncs gracefully

#### Large Datasets
- [ ] **Performance:** Load 100 orders < 1 second
- [ ] **Pagination:** Load 20 orders at a time
- [ ] **Infinite Scroll:** Smooth scrolling with 500+ orders
- [ ] **Memory Usage:** < 50MB for 1000 orders
- [ ] **Search:** Filter 1000 orders < 300ms

**Load Testing:**
```
Test Data Sizes:
- Small: 5 orders (new user)
- Medium: 50 orders (regular user)
- Large: 200 orders (heavy user)
- Stress: 1000 orders (edge case)

Metrics to Track:
- Initial load time
- Scroll performance (FPS)
- Memory usage
- Search/filter response time
```

#### Order Details
- [ ] **Complete Data:** All items, prices, addresses displayed
- [ ] **Status History:** Timeline of order states
- [ ] **Receipt Download:** PDF downloads correctly
- [ ] **Image Loading:** Thumbnails load asynchronously
- [ ] **Deep Link:** Share order URL opens app

---

### 2.4 Quick Reorder

#### Validation Logic
- [ ] **Item Availability:** Unavailable items flagged
- [ ] **Price Changes:** Show price difference prominently
- [ ] **Location Match:** Only reorder from same location
- [ ] **Option Availability:** Check if add-ons still available
- [ ] **Business Hours:** Prevent reorder to closed location

**Test Scenarios:**
```
Scenario 1: Price Increased
- Original: Hummus Bowl ₪25
- Current: Hummus Bowl ₪28
- Expected: Warning "Price increased by ₪3", show new total

Scenario 2: Item Unavailable
- Original: 2x Falafel Bowl, 1x Salad
- Current: Falafel Bowl out of stock
- Expected: "Falafel Bowl unavailable", option to remove or substitute

Scenario 3: Multiple Issues
- Price increase + unavailable option
- Expected: Show all issues, allow user to review

Scenario 4: Perfect Reorder
- All items available, no price changes
- Expected: Direct to checkout, no warnings
```

#### Edge Cases
- [ ] **Empty Order:** Historical order with 0 items (data corruption)
- [ ] **Deleted Items:** Items removed from menu entirely
- [ ] **Category Change:** Item moved to different category
- [ ] **Option Renamed:** Old option ID maps to new name
- [ ] **Location Closed:** Original location permanently closed

---

### 2.5 Payment

#### Security Testing (CRITICAL)
- [ ] **No Plaintext Cards:** Never log or store full card numbers
- [ ] **Tokenization:** Cards tokenized client-side before transmission
- [ ] **CVV Handling:** CVV never stored, only used for transaction
- [ ] **SSL Pinning:** Certificate pinning for API calls
- [ ] **Root Detection:** Warn if device is rooted
- [ ] **Screenshot Blocking:** Disable screenshots on payment screens

**NEVER use real cards in testing. Use test cards only:**
```
Test Credit Cards (Sandbox):
- Visa Success: 4580 0000 0000 0000
- Visa Declined: 4580 1111 1111 1111
- MasterCard Success: 5326 0000 0000 0000
- 3D Secure: 4580 2222 2222 2222 (requires authentication)
```

#### Error Scenarios
- [ ] **Insufficient Funds:** Clear error message, suggest retry
- [ ] **Expired Card:** Detect before submission
- [ ] **Invalid CVV:** Show field error
- [ ] **Network Timeout:** Retry logic, prevent double-charging
- [ ] **Gateway Down:** Fallback to alternative payment method
- [ ] **Rate Limit:** Queue payment, retry after cooldown

**Test Matrix:**
| Scenario | Expected Result | User Action |
|----------|-----------------|-------------|
| Card declined | "Payment declined" error | Retry/change card |
| Network timeout | "Processing..." then retry | Wait or cancel |
| Gateway error | "Service unavailable" | Try again later |
| Invalid card | Field validation error | Correct input |
| 3D Secure | Redirect to bank auth | Complete authentication |

#### Idempotency
- [ ] **Duplicate Prevention:** Same order not charged twice
- [ ] **Retry Safety:** Safe to retry failed payments
- [ ] **Transaction ID:** Unique ID per payment attempt
- [ ] **Status Polling:** Check payment status if app crashes

---

### 2.6 Contact Methods

#### Phone Integration
- [ ] **Tap to Call:** Opens dialer with correct number
- [ ] **International Format:** +972-50-123-4567 displayed correctly
- [ ] **No Dialer:** Show error if device can't make calls
- [ ] **Permission:** No special permission required for dial intent

#### WhatsApp Integration
- [ ] **Deep Link:** Opens WhatsApp with correct number
- [ ] **WhatsApp Not Installed:** Fallback to web.whatsapp.com
- [ ] **Pre-filled Message:** "Hi, I have a question about..." (optional)
- [ ] **Business Account:** Links to Gan Sipur business profile

#### Email Integration
- [ ] **Mailto Link:** Opens email client with recipient
- [ ] **No Email App:** Show error, copy email to clipboard
- [ ] **Subject Pre-filled:** "Question about [Location Name]"

**Test Cases:**
```
Device Configurations:
- Phone with dialer, WhatsApp, Gmail installed
- Tablet without phone capability
- Phone without WhatsApp (only regular SMS)
- Device with multiple email clients

Expected Behavior:
- Always show contact options
- Disable unavailable options
- Provide alternative (e.g., copy number to clipboard)
```

---

### 2.7 Multi-Location Support

#### Location Switching
- [ ] **Cart Warning:** Warn user before switching with items in cart
- [ ] **Cart Clearing:** Clear cart or save for later
- [ ] **Menu Reload:** Fetch new location's menu
- [ ] **Hours Update:** Display new location's hours
- [ ] **Distance Update:** Recalculate distance

#### Data Consistency
- [ ] **Separate Caches:** Each location has its own menu cache
- [ ] **Favorites Per Location:** (if implemented)
- [ ] **Order History:** Shows orders from all locations
- [ ] **Default Location:** Remember user's preferred location

**Test Scenarios:**
```
Scenario 1: Switch with Empty Cart
- User at Location A
- Switch to Location B
- Expected: Immediate switch, no warning

Scenario 2: Switch with Items in Cart
- User at Location A, 3 items in cart (₪75)
- Switch to Location B
- Expected: Warning "Your cart will be cleared. Continue?"
- Options: [Clear Cart & Switch] [Cancel]

Scenario 3: Order at Different Location
- User has history at Location A
- Travels to Location C
- Expected: See Location C as nearest, can order there

Scenario 4: Location Temporarily Closed
- User's default is Location A (currently closed)
- Expected: Suggest nearest open location
```


---

## 3. Security Testing

### 3.1 Authentication Testing

#### JWT Token Security
- [ ] **Token Storage:** Stored in Android EncryptedSharedPreferences
- [ ] **Token Expiry:** Handled gracefully with refresh
- [ ] **Token Refresh:** Automatic refresh before expiry
- [ ] **Token Invalidation:** Logout invalidates token server-side
- [ ] **Concurrent Sessions:** Multiple devices allowed (or not, per business rule)

**Attack Scenarios:**
- [ ] **Token Theft:** If token stolen, limited damage (30-day expiry)
- [ ] **Token Replay:** Server detects replayed tokens
- [ ] **XSS/Injection:** Token not exposed to JavaScript (native app)

#### Session Management
- [ ] **Auto-Logout:** After 90 days of inactivity
- [ ] **Forced Logout:** If suspicious activity detected
- [ ] **Device Binding:** Token tied to device ID
- [ ] **Remote Logout:** User can logout from other devices

#### Password Security
- [ ] **Complexity Rules:** 8+ chars, uppercase, lowercase, number, special char
- [ ] **Weak Passwords:** Reject common passwords ("password123")
- [ ] **Hashing:** Passwords hashed server-side (bcrypt/Argon2)
- [ ] **No Plaintext:** Never logged or stored in plaintext
- [ ] **Password Reset:** Secure reset flow via email

---

### 3.2 API Security

#### Injection Attacks
- [ ] **SQL Injection:** API inputs sanitized
- [ ] **NoSQL Injection:** MongoDB queries parameterized
- [ ] **Command Injection:** No shell commands from user input
- [ ] **Path Traversal:** File paths validated

**Test Inputs:**
```sql
-- SQL Injection Attempts
Email: admin' OR '1'='1
Phone: +972'; DROP TABLE users; --

-- NoSQL Injection
Search: { "$ne": null }
Filter: { "$gt": "" }

-- Path Traversal
File: ../../etc/passwd
Image: ../../../secret.key
```

#### Input Validation
- [ ] **Field Length:** Max lengths enforced
- [ ] **Special Characters:** Properly escaped
- [ ] **Email Format:** RFC 5322 validation
- [ ] **Phone Format:** E.164 international format
- [ ] **JSON Structure:** Reject malformed JSON

#### Rate Limiting
- [ ] **Anonymous:** 50 req/min per IP (verified)
- [ ] **Authenticated:** 200 req/min per user (verified)
- [ ] **Order Placement:** 5 orders/min per user (verified)
- [ ] **Login Attempts:** 5 failed attempts → account lockout (15 min)

**Test Scenarios:**
```
Test 1: Login Brute Force
- Attempt 100 login requests in 1 minute
- Expected: First 5 fail normally, then 429 Rate Limit error

Test 2: Order Spam
- Attempt 10 orders in 1 minute
- Expected: First 5 succeed, next 5 rejected with 429

Test 3: API Abuse
- Send 300 requests/minute (authenticated)
- Expected: 429 after 200 requests, with Retry-After header
```

---

### 3.3 Payment Security (PCI DSS Compliance)

#### PCI DSS Requirements
- [ ] **No Card Storage:** App never stores full PAN
- [ ] **Tokenization:** Cards tokenized via payment gateway SDK
- [ ] **Encrypted Transmission:** All payment data over TLS 1.2+
- [ ] **Secure Coding:** No hardcoded keys or secrets
- [ ] **Logging:** Payment data never logged (even in debug)

#### SSL/TLS Verification
- [ ] **Certificate Pinning:** API certificate pinned in app
- [ ] **TLS Version:** Only TLS 1.2+ allowed
- [ ] **Cipher Suites:** Strong ciphers only (AES-256)
- [ ] **MITM Detection:** Detect proxy/MITM attempts
- [ ] **Self-Signed Certs:** Reject self-signed certificates

**Testing Tools:**
- Charles Proxy: Test MITM detection
- Burp Suite: Intercept API traffic
- OWASP ZAP: Automated security scanning

#### Data Encryption
- [ ] **At Rest:** Sensitive data encrypted (EncryptedSharedPreferences)
- [ ] **In Transit:** HTTPS for all API calls
- [ ] **Key Management:** Encryption keys from Android Keystore
- [ ] **Backup Exclusion:** Sensitive data excluded from backups

---

### 3.4 Privacy & Data Protection

#### GDPR/Privacy Compliance
- [ ] **Consent:** User consents to data collection
- [ ] **Data Minimization:** Only collect necessary data
- [ ] **Right to Deletion:** User can delete account & data
- [ ] **Data Export:** User can export their data (GDPR)
- [ ] **Anonymization:** Analytics anonymized

#### Permissions Audit
- [ ] **Location:** Justified and optional
- [ ] **Internet:** Required for API access
- [ ] **Storage:** For cache only
- [ ] **Camera:** Not used
- [ ] **Contacts:** Not used
- [ ] **Microphone:** Not used

**Privacy Red Flags to Avoid:**
- ❌ Accessing clipboard without user action
- ❌ Collecting device info beyond necessary
- ❌ Tracking location in background
- ❌ Sharing data with 3rd parties without consent


---

## 4. Performance Testing

### 4.1 App Startup Time

**Targets:**
- **Cold Start:** < 2 seconds (app not in memory)
- **Warm Start:** < 1 second (app in memory)
- **Hot Start:** < 500ms (app in foreground)

**Measurement:**
```kotlin
// Measure startup time in Logcat
$ adb logcat | grep "Displayed"
// Output: Displayed com.gansipur.android/.MainActivity: +1s234ms
```

**Optimization Checks:**
- [ ] Lazy load non-critical features
- [ ] Initialize SDK asynchronously
- [ ] Defer analytics until after first screen
- [ ] Use splash screen for perceived performance
- [ ] Pre-load critical data (nearest location)

---

### 4.2 API Response Handling

#### Response Time Expectations
| Endpoint | Target | Max Acceptable |
|----------|--------|----------------|
| GET /locations | 200ms | 500ms |
| GET /menu | 300ms | 800ms |
| POST /orders | 500ms | 1500ms |
| GET /orders (history) | 400ms | 1000ms |
| POST /auth/login | 300ms | 800ms |

#### Slow Network Simulation
- [ ] **3G (750ms latency, 400 kbps):** App usable
- [ ] **2G (1500ms latency, 100 kbps):** Show loading states
- [ ] **Packet Loss (10%):** Retry logic works
- [ ] **High Latency (2000ms):** Timeout, show error

**Testing with Android Emulator:**
```bash
# Simulate slow network
$ adb shell settings put global network_speed_type gsm  # 2G
$ adb shell settings put global network_speed_type umts  # 3G

# Simulate latency
$ adb shell settings put global network_latency_type gprs  # 300ms
```

#### Timeout Handling
- [ ] **Connection Timeout:** 10 seconds
- [ ] **Read Timeout:** 15 seconds
- [ ] **Write Timeout:** 15 seconds
- [ ] **Retry Logic:** 3 retries with exponential backoff (1s, 2s, 4s)
- [ ] **Circuit Breaker:** Fail fast after multiple failures

---

### 4.3 Large Order History Performance

**Test Data Sets:**
```
Small User: 5 orders
Medium User: 50 orders  
Heavy User: 200 orders
Stress Test: 1000 orders (should never happen, but test anyway)
```

**Metrics to Track:**
| Operation | Small | Medium | Heavy | Stress |
|-----------|-------|--------|-------|--------|
| Initial Load | < 200ms | < 500ms | < 1s | < 3s |
| Scroll FPS | 60 fps | 60 fps | 55+ fps | 50+ fps |
| Search | < 50ms | < 100ms | < 300ms | < 500ms |
| Memory | 20 MB | 30 MB | 50 MB | 100 MB |

**Optimization Techniques:**
- [ ] Pagination (load 20 at a time)
- [ ] Image lazy loading
- [ ] RecyclerView view recycling
- [ ] Database indexing on order_date
- [ ] Archive old orders (> 1 year)

---

### 4.4 Memory Usage

**Targets:**
- **Idle:** < 50 MB
- **Active Usage:** < 100 MB
- **Peak (image loading):** < 150 MB
- **Memory Leaks:** None (use LeakCanary)

**Testing Tools:**
```bash
# Monitor memory usage
$ adb shell dumpsys meminfo com.gansipur.android

# Detect memory leaks
// Add to build.gradle
debugImplementation 'com.squareup.leakcanary:leakcanary-android:2.10'
```

**Common Memory Issues to Check:**
- [ ] **Image Caching:** Use Glide/Coil with proper cache limits
- [ ] **Activity Leaks:** No static references to contexts
- [ ] **Listener Leaks:** Unregister listeners in onDestroy()
- [ ] **Thread Leaks:** Cancel coroutines/RxJava streams
- [ ] **Collection Leaks:** Clear lists when no longer needed

---

### 4.5 Battery Consumption

**Target:** < 2% battery drain per hour of active use

**Testing Methodology:**
1. Fully charge device to 100%
2. Use app continuously for 30 minutes
3. Check battery stats: Settings → Battery → App usage
4. Expected: < 1% drain

**Battery Drains to Prevent:**
- ❌ Constant GPS polling (use geofencing instead)
- ❌ Background network requests when app closed
- ❌ Wake locks that prevent sleep
- ❌ Continuous animations
- ❌ Screen staying on unnecessarily

**Optimization Checklist:**
- [ ] Use WorkManager for background tasks
- [ ] Batch network requests
- [ ] GPS updates only when location screen open
- [ ] Respect Doze mode restrictions
- [ ] Use JobScheduler for non-urgent tasks

---

### 4.6 Network Conditions Testing

**Test Matrix:**
| Network Type | Latency | Bandwidth | Packet Loss | Expected Behavior |
|--------------|---------|-----------|-------------|-------------------|
| WiFi (Good) | 20ms | 50 Mbps | 0% | Instant loading |
| 4G LTE | 50ms | 10 Mbps | 0% | Fast loading |
| 3G | 200ms | 1 Mbps | 0% | Show loading states |
| 2G | 500ms | 100 Kbps | 2% | Warn slow connection |
| Poor WiFi | 1000ms | 100 Kbps | 10% | Retry logic active |
| Offline | N/A | 0 | 100% | Cached data shown |

**Testing Scenarios:**
1. **Network Switch:** WiFi → 4G mid-request (should complete)
2. **Airplane Mode:** Enable mid-order (show error, allow retry)
3. **Connection Drop:** Brief disconnection (auto-retry)
4. **Slow Upload:** Large image upload on 3G (show progress)
5. **API Timeout:** Server not responding (timeout after 15s)


---

## 5. Compatibility Testing

### 5.1 Android Version Matrix

**Supported Versions:** Android 6.0 (API 23) → Android 14 (API 34)

**Priority Testing:**
| Version | Market Share | Priority | Test Coverage |
|---------|--------------|----------|---------------|
| Android 14 | 5% | P1 | Full automated + manual |
| Android 13 | 15% | P1 | Full automated + manual |
| Android 12 | 20% | P0 | Full automated + manual |
| Android 11 | 18% | P0 | Full automated + manual |
| Android 10 | 15% | P1 | Automated + spot check |
| Android 9 | 12% | P2 | Automated only |
| Android 8 | 8% | P2 | Smoke test only |
| Android 7 | 5% | P3 | Smoke test only |
| Android 6 | 2% | P3 | Smoke test only |

**Version-Specific Tests:**
- [ ] **Android 13+:** Notification permissions work
- [ ] **Android 12:** Splash screen API correct
- [ ] **Android 11:** Storage access updates
- [ ] **Android 10:** Dark mode support
- [ ] **Android 9:** Network security config
- [ ] **Android 8:** Notification channels
- [ ] **Android 7:** Multi-window mode
- [ ] **Android 6:** Runtime permissions

---

### 5.2 Screen Sizes & Densities

**Test Devices:**
| Category | Resolution | Density | Example Device | Priority |
|----------|------------|---------|----------------|----------|
| Small Phone | 720x1280 | mdpi | Samsung J5 | P2 |
| Normal Phone | 1080x1920 | xhdpi | Pixel 4a | P0 |
| Large Phone | 1440x2560 | xxhdpi | Samsung S21 | P1 |
| Foldable | 2208x1768 | xhdpi | Samsung Fold | P3 |
| Tablet 7" | 800x1280 | mdpi | Nexus 7 | P2 |
| Tablet 10" | 1920x1200 | xhdpi | Samsung Tab | P2 |

**Layout Tests:**
- [ ] **Portrait:** All screens display correctly
- [ ] **Landscape:** Critical screens support landscape
- [ ] **Screen Rotation:** State preserved on rotation
- [ ] **Small Screens:** No text cutoff on 4" screens
- [ ] **Large Screens:** No stretched layouts on tablets
- [ ] **Foldables:** Handles fold/unfold transitions

**Common Issues:**
- Text too small on hdpi devices
- Images pixelated on xxxhdpi devices
- Buttons cut off on small screens
- Excessive white space on tablets
- Fixed widths break on landscape

---

### 5.3 Device Manufacturer Variations

**Priority Manufacturers (Israel Market):**
1. **Samsung** (40% market share) - Priority P0
2. **Xiaomi** (25% market share) - Priority P1
3. **Oppo** (15% market share) - Priority P2
4. **Google Pixel** (10% market share) - Priority P1
5. **OnePlus** (5% market share) - Priority P2
6. **Other** (5% market share) - Priority P3

**Manufacturer-Specific Issues to Test:**
- [ ] **Samsung:** Knox security, Samsung Pay conflicts
- [ ] **Xiaomi:** MIUI permission restrictions
- [ ] **Huawei:** HMS instead of GMS (Play Services)
- [ ] **OnePlus:** Aggressive battery optimization
- [ ] **Oppo/Vivo:** ColorOS permission prompts

---

### 5.4 Low-End Device Performance

**Test Device Profile:**
- **CPU:** Quad-core 1.4 GHz
- **RAM:** 2 GB
- **Storage:** 16 GB (with < 1 GB free)
- **GPU:** Adreno 304 or Mali-400
- **Example:** Samsung Galaxy J2, Xiaomi Redmi 7A

**Performance Targets on Low-End:**
- [ ] **App Startup:** < 4 seconds (cold start)
- [ ] **Screen Transitions:** Smooth (30+ fps acceptable)
- [ ] **List Scrolling:** No jank
- [ ] **Memory Usage:** < 80 MB peak
- [ ] **APK Size:** < 20 MB (user downloads over 3G)

**Low-End Optimizations:**
- [ ] Image resolution adjusted per density
- [ ] Animations disabled on low-tier devices
- [ ] Aggressive memory management
- [ ] Reduced cache sizes
- [ ] Deferred initialization of heavy SDKs


---

## 6. Critical Path Test Cases

### 6.1 Happy Path Scenarios (50+ Cases)

#### Test Case #001: Complete First Order
**Priority:** P0 - Critical  
**Preconditions:** New user, app freshly installed, GPS enabled  
**Steps:**
1. Launch app
2. Grant location permission when prompted
3. See nearest location displayed on home screen
4. Verify location shows "Open" status (test during business hours)
5. Tap "View Menu"
6. Browse menu, verify images load
7. Tap "Hummus Bowl" item
8. View item details
9. Tap "Add to Cart"
10. Verify cart badge shows "1"
11. Tap cart icon
12. Verify item in cart with correct price
13. Tap "Checkout"
14. Enter delivery address: Street, City, Floor, Apt
15. Tap "Continue"
16. Tap "Add Payment Method"
17. Enter test card: 4580 0000 0000 0000, Exp: 12/26, CVV: 123
18. Tap "Save Card"
19. Review order summary
20. Tap "Place Order"
21. Verify loading indicator
22. See order confirmation screen
23. Verify order number displayed (format: GS-YYYYMMDD-XXX)
24. Tap "View Order"
25. Verify order details correct

**Expected Result:** Order placed successfully, user sees confirmation  
**Actual Result:** _____________  
**Pass/Fail:** _____________  
**Notes:** _____________

---

#### Test Case #002: Quick Reorder from History
**Priority:** P0 - Critical  
**Preconditions:** User logged in, has at least 1 past order  
**Steps:**
1. Launch app (already logged in)
2. Tap "Orders" tab
3. Verify order history loads (< 2 seconds)
4. Tap most recent order
5. Verify order details displayed
6. Tap "Reorder" button
7. Verify items added to cart
8. If price warning shown, tap "Continue"
9. Cart screen opens with items
10. Tap "Checkout"
11. Verify saved address pre-filled
12. Verify saved payment method selected
13. Tap "Place Order"
14. Verify order placed
15. Verify order appears at top of history

**Expected Result:** Reorder completed in < 30 seconds  
**Actual Result:** _____________  
**Pass/Fail:** _____________

---

#### Test Case #003: Find & Call Location
**Priority:** P1 - High  
**Preconditions:** User has granted location permission  
**Steps:**
1. Launch app
2. Home screen shows nearest location
3. Tap location card
4. View location details screen
5. Verify: Address, Phone, Hours displayed
6. Verify: "Open until X:XX PM" status shown
7. Tap "Call" button
8. Verify: Dialer opens with correct number (+972-XX-XXX-XXXX)
9. Verify: Number is dialable (don't actually call in test)
10. Press back to return to app
11. Tap "WhatsApp" button
12. Verify: WhatsApp opens (or browser if not installed)
13. Verify: Business contact pre-selected

**Expected Result:** Contact methods work correctly  
**Actual Result:** _____________  
**Pass/Fail:** _____________

---

#### Test Case #004: Location Permission Denied Graceful Degradation
**Priority:** P1 - High  
**Preconditions:** Fresh install or cleared permissions  
**Steps:**
1. Launch app
2. Permission prompt appears
3. Tap "Deny"
4. Verify: No crash
5. Verify: Manual location picker shown
6. Verify: List of all locations displayed
7. Tap "Tel Aviv - Rothschild"
8. Verify: Location details shown
9. Verify: Menu accessible
10. Complete order (no GPS needed after selection)

**Expected Result:** App fully functional without GPS  
**Actual Result:** _____________  
**Pass/Fail:** _____________

---

#### Test Case #005: Network Error During Checkout
**Priority:** P0 - Critical  
**Preconditions:** User with items in cart, ready to checkout  
**Steps:**
1. Add items to cart
2. Proceed to checkout
3. Fill in delivery details
4. Select payment method
5. Enable Airplane Mode on device
6. Tap "Place Order"
7. Verify: Loading indicator shows
8. After timeout (15 sec), verify error message: "Network error. Please check connection."
9. Verify: "Retry" button shown
10. Disable Airplane Mode
11. Tap "Retry"
12. Verify: Order completes successfully
13. Verify: NOT double-charged (check order history)

**Expected Result:** Graceful error, safe retry  
**Actual Result:** _____________  
**Pass/Fail:** _____________

---

### 6.2 Edge Case Test Matrix

| # | Scenario | Input | Expected Output | Priority |
|---|----------|-------|-----------------|----------|
| E001 | Empty menu category | Select category with 0 items | "No items in this category" message | P2 |
| E002 | Cart with unavailable item | Item becomes unavailable after adding | Warning shown, option to remove | P1 |
| E003 | Address with special chars | Address: "Apt #5, Floor 2½" | Saved correctly, displays correctly | P2 |
| E004 | Very long order (50 items) | Add 50 items to cart | Cart total calculates correctly, order succeeds | P2 |
| E005 | Simultaneous orders | Open app on 2 devices, order simultaneously | Both orders succeed with different IDs | P2 |
| E006 | Payment with expired card | Card expiry: 01/2020 | Validation error before submission | P1 |
| E007 | Midnight order (time edge) | Order at 11:59 PM, restaurant closes at 12:00 AM | Order accepted if placed before midnight | P1 |
| E008 | DST transition | Order during DST spring forward | Time calculations correct | P2 |
| E009 | Hebrew input in notes | Special instructions: "ללא בצל" | Hebrew displays correctly in order | P1 |
| E010 | Emoji in address | Address: "Green Building 🏢" | Emoji stripped or preserved (decide which) | P3 |
| E011 | Location at exact 0.0 km | User GPS exactly matches restaurant | Distance shows "0 m" or "At location" | P3 |
| E012 | Location 500 km away | User in Eilat, restaurant in Tel Aviv | Shows "500 km away", delivery unavailable | P2 |
| E013 | No locations available | API returns empty locations list | "No locations nearby" message | P2 |
| E014 | All locations closed | All locations closed for holiday | "All locations closed" message, show next open time | P1 |
| E015 | Order during closing | Restaurant closing time updated mid-order | Warning shown, order rejected if submitted after close | P1 |

---

### 6.3 Regression Test Checklist

**Run this checklist before every release:**

#### Core Functionality
- [ ] User registration and login work
- [ ] Location permissions requested and handled
- [ ] Nearest location displayed correctly
- [ ] Menu loads and displays properly
- [ ] Items can be added to cart
- [ ] Cart total calculates correctly
- [ ] Checkout flow completes
- [ ] Payment processing works (test cards)
- [ ] Order confirmation screen shows
- [ ] Order appears in history

#### Navigation
- [ ] Bottom navigation tabs work
- [ ] Back button functions correctly
- [ ] Deep links open correct screens
- [ ] Screen rotation preserves state
- [ ] App doesn't crash on any screen

#### Data Persistence
- [ ] Login session persists across app restarts
- [ ] Cart contents saved if app closed
- [ ] Order history cached for offline view
- [ ] User preferences saved
- [ ] Saved addresses persist

#### Error Handling
- [ ] Network errors shown gracefully
- [ ] API errors displayed with messages
- [ ] Validation errors highlighted
- [ ] Payment failures handled correctly
- [ ] Offline mode works

#### Performance
- [ ] App starts in < 2 seconds (cold)
- [ ] No frame drops during scrolling
- [ ] Images load progressively
- [ ] No memory leaks detected
- [ ] No ANRs (Application Not Responding)

#### UI/UX
- [ ] All text readable (no cutoffs)
- [ ] All buttons tappable
- [ ] Loading indicators show during waits
- [ ] Success/error messages clear
- [ ] Hebrew RTL layout correct

---

### 6.4 Exploratory Testing Guidelines

**Weekly 2-Hour Sessions - Focus Areas:**

#### Week 1: Happy Path
- Pretend to be a first-time user
- Try to complete an order as quickly as possible
- Note any confusing steps
- Check if copy/labels are clear

#### Week 2: Edge Cases
- Try unusual inputs (special characters, very long text)
- Test boundary conditions (minimum/maximum values)
- Rapidly tap buttons (race conditions)
- Interrupt flows (go back, minimize app)

#### Week 3: Error States
- Force network errors (Airplane Mode)
- Test with no/poor internet
- Trigger validation errors
- Simulate payment failures

#### Week 4: Accessibility
- Enable TalkBack, navigate app
- Increase font size to maximum
- Test in high contrast mode
- Check color blind accessibility

**Exploratory Testing Charter Template:**
```
Date: __________
Tester: __________
Duration: 2 hours

Focus Area: ___________________________

What I Tested:
-
-
-

Issues Found:
1. [BUG-XXX] Description
2. [BUG-XXX] Description

Questions Raised:
1.
2.

Notes:
```


---

## 7. Bug Reporting

### 7.1 Bug Severity Definitions

#### Severity 1: Critical (P0)
**Definition:** App is unusable, data loss, security breach  
**Examples:**
- App crashes on startup (100% repro rate)
- Cannot complete checkout (payment fails always)
- User data deleted unexpectedly
- Security vulnerability (exposed credentials)

**SLA:** Fix within 24 hours, hotfix release  
**Escalation:** Immediate notification to engineering lead

---

#### Severity 2: High (P1)
**Definition:** Major feature broken, workaround exists  
**Examples:**
- Location finder not working (but manual selection works)
- Order history not loading (can still place orders)
- Images not loading (menu text still visible)
- Payment fails with one card type (others work)

**SLA:** Fix in next patch release (within 1 week)  
**Escalation:** Engineering lead notified within 4 hours

---

#### Severity 3: Medium (P2)
**Definition:** Minor feature issue, user can continue  
**Examples:**
- Sort order incorrect on locations
- Incorrect currency symbol (₪ vs ILS)
- Minor UI layout issue (text wrapping)
- Non-blocking error message displayed

**SLA:** Fix in next minor release (within 2 weeks)  
**Escalation:** Added to sprint backlog

---

#### Severity 4: Low (P3)
**Definition:** Cosmetic issue, enhancement request  
**Examples:**
- Button color slightly off
- Typo in text ("Ordner" vs "Order")
- Animation jank
- Feature request

**SLA:** Fix in future release (no deadline)  
**Escalation:** Backlog item, prioritized by PM

---

### 7.2 Bug Report Template

```markdown
## Bug Report: [BUG-XXXX] Short Title

**Reporter:** [Your Name]  
**Date:** YYYY-MM-DD  
**Severity:** [P0/P1/P2/P3]  
**Status:** [New/In Progress/Fixed/Won't Fix/Duplicate]  
**Assigned To:** [Engineer Name]

### Environment
- **App Version:** 1.0.5 (Build 105)
- **Android Version:** 12 (API 31)
- **Device:** Samsung Galaxy S21
- **Network:** WiFi / 4G / Offline
- **Server:** Production / Staging

### Summary
One-sentence description of the issue.

### Steps to Reproduce
1. Launch app
2. Navigate to X
3. Tap Y button
4. Observe error

### Expected Behavior
What should happen.

### Actual Behavior
What actually happens.

### Reproduction Rate
- [X] 100% (Always)
- [ ] 75% (Frequently)
- [ ] 50% (Sometimes)
- [ ] 25% (Rarely)
- [ ] < 10% (Once)

### Screenshots/Videos
[Attach screenshots or screen recording]

### Logs
```
[Paste relevant logcat output]
```

### Additional Context
- User ID: user_123456
- Order ID: order_67890 (if applicable)
- Location ID: loc_tlv_001 (if applicable)
- Related Bugs: BUG-0123

### Workaround
Is there a way for users to work around this issue?

### Suggested Fix
(Optional) Technical suggestions for fixing

```

---

### 7.3 Bug Triage Process

**Daily Bug Triage Meeting (15 minutes):**
1. Review new bugs reported in last 24 hours
2. Assign severity based on criteria
3. Assign to engineer or backlog
4. Set target fix version

**Triage Decisions:**
- **Fix Now:** P0 critical bugs
- **Fix Next Sprint:** P1 high-priority bugs
- **Backlog:** P2/P3 lower priority
- **Won't Fix:** Not actually a bug, by design
- **Duplicate:** Already reported, link to original
- **Need More Info:** Request additional details from reporter


---

## 8. Pre-Release Checklist

### 8.1 Functional Testing ✓

**Core Features:**
- [ ] User can register new account
- [ ] User can login with existing account
- [ ] Location finder shows nearest location
- [ ] Manual location selection works
- [ ] Menu displays correctly (images, prices)
- [ ] Items can be added to cart
- [ ] Cart calculations correct (subtotal, fees, total)
- [ ] Checkout flow completes
- [ ] Payment processing works (test & production modes)
- [ ] Order confirmation shown
- [ ] Order appears in history
- [ ] Order details accessible
- [ ] Reorder functionality works
- [ ] Location switching works
- [ ] Contact methods work (phone, WhatsApp, email)

**Opening Hours:**
- [ ] Current status shown correctly (open/closed)
- [ ] Regular hours displayed
- [ ] Special hours displayed
- [ ] Timezone handling correct

**Edge Cases:**
- [ ] Offline mode works (cached data)
- [ ] Network errors handled gracefully
- [ ] Payment errors handled gracefully
- [ ] Invalid inputs validated
- [ ] Location permission denial handled

---

### 8.2 UI/UX Testing ✓

**Visual Consistency:**
- [ ] All screens follow design system
- [ ] Colors correct (brand colors)
- [ ] Typography consistent
- [ ] Icons correct size and style
- [ ] Spacing consistent (margins, padding)
- [ ] Images load and display correctly
- [ ] No placeholder text ("Lorem Ipsum")
- [ ] No broken images (image_not_found)

**Accessibility:**
- [ ] All buttons have content descriptions (TalkBack)
- [ ] Touch targets at least 48dp x 48dp
- [ ] Color contrast ratios meet WCAG AA (4.5:1)
- [ ] Text scales with system font size
- [ ] No text smaller than 12sp
- [ ] RTL layout works for Hebrew

**Responsiveness:**
- [ ] Tested on small screen (4.5")
- [ ] Tested on large screen (6.5")
- [ ] Tested on tablet (10")
- [ ] Portrait orientation works
- [ ] Landscape orientation works (where applicable)
- [ ] Screen rotation preserves state

---

### 8.3 Performance Testing ✓

**Speed:**
- [ ] Cold app start < 2 seconds
- [ ] Screen transitions smooth (60 fps)
- [ ] List scrolling smooth (no jank)
- [ ] Images load progressively
- [ ] API responses < 1 second (95th percentile)

**Resource Usage:**
- [ ] Memory usage < 100 MB (active use)
- [ ] No memory leaks (tested with LeakCanary)
- [ ] Battery drain < 2% per hour
- [ ] APK size < 20 MB
- [ ] No excessive CPU usage

**Network:**
- [ ] Works on 3G network
- [ ] Handles slow networks gracefully
- [ ] Timeouts set correctly (15 sec)
- [ ] Retry logic works

---

### 8.4 Security Testing ✓

**Authentication:**
- [ ] Passwords never logged
- [ ] Tokens stored in EncryptedSharedPreferences
- [ ] Token refresh works
- [ ] Logout clears sensitive data

**API Security:**
- [ ] All API calls use HTTPS
- [ ] Certificate pinning enabled
- [ ] Rate limiting works
- [ ] Invalid tokens rejected

**Payment Security:**
- [ ] No full card numbers stored
- [ ] CVV not stored
- [ ] Cards tokenized client-side
- [ ] PCI DSS compliance verified
- [ ] Screenshot disabled on payment screens

**Data Protection:**
- [ ] Sensitive data encrypted at rest
- [ ] Sensitive data excluded from backups
- [ ] No data leaks in logs
- [ ] Privacy policy link included

---

### 8.5 Compatibility Testing ✓

**Android Versions:**
- [ ] Tested on Android 12 (minimum)
- [ ] Tested on Android 13
- [ ] Tested on Android 14 (latest)
- [ ] Smoke tested on Android 6.0 (min supported)

**Devices:**
- [ ] Tested on Samsung device
- [ ] Tested on Pixel device
- [ ] Tested on low-end device (2GB RAM)
- [ ] Tested on tablet

**Network Types:**
- [ ] WiFi
- [ ] 4G LTE
- [ ] 3G
- [ ] Network switching (WiFi ↔ 4G)
- [ ] Offline mode

---

### 8.6 Localization Testing ✓

**Hebrew (he-IL):**
- [ ] All strings translated
- [ ] RTL layout correct
- [ ] No reversed numbers/dates
- [ ] Currency format correct (₪ before number)
- [ ] Date format: DD/MM/YYYY

**English (en-US):**
- [ ] All strings in English
- [ ] LTR layout correct
- [ ] Currency format: $XX.XX
- [ ] Date format: MM/DD/YYYY

**Mixed Content:**
- [ ] Menu items display both Hebrew and English
- [ ] Switching languages works without restart

---

### 8.7 Regulatory Compliance ✓

**Google Play Requirements:**
- [ ] Target API level 33+ (Android 13)
- [ ] App Bundle (.aab) generated
- [ ] ProGuard/R8 enabled (release build)
- [ ] Proper permissions declared in manifest
- [ ] Privacy policy URL added
- [ ] Content rating questionnaire completed
- [ ] Screenshots prepared (phone + tablet)
- [ ] Feature graphic (1024x500) prepared
- [ ] App icon (512x512) prepared

**Legal:**
- [ ] Privacy policy reviewed
- [ ] Terms of service reviewed
- [ ] Cookie policy (if applicable)
- [ ] GDPR compliance verified
- [ ] Age restriction set (if needed)

---

### 8.8 Analytics & Monitoring ✓

**Analytics Tracking:**
- [ ] App opened event
- [ ] Screen view events
- [ ] Order placed event
- [ ] Payment success/failure events
- [ ] Error events (crashes, API errors)
- [ ] User properties set (user_id, location)

**Crash Reporting:**
- [ ] Crash reporting SDK integrated (Firebase Crashlytics)
- [ ] Test crash triggers a report
- [ ] Non-fatal errors logged
- [ ] User IDs attached to reports

**Monitoring:**
- [ ] API health checks working
- [ ] Performance monitoring enabled
- [ ] Network request monitoring enabled

---

### 8.9 Release Artifacts ✓

**Build:**
- [ ] Release build generated (not debug)
- [ ] Build signed with release keystore
- [ ] Version code incremented
- [ ] Version name updated (e.g., 1.0.5)
- [ ] ProGuard mappings saved (for crash deobfuscation)

**Documentation:**
- [ ] Release notes written
- [ ] Known issues documented
- [ ] API changes documented (if backend updated)
- [ ] Changelog updated

**Store Listing:**
- [ ] App title (max 30 chars)
- [ ] Short description (max 80 chars)
- [ ] Full description (max 4000 chars)
- [ ] Screenshots (at least 2)
- [ ] Feature graphic
- [ ] Promo video (optional)
- [ ] Category selected (Food & Drink)
- [ ] Tags/keywords set

---

### 8.10 Rollout Plan ✓

**Staged Rollout:**
- [ ] **Day 1:** Release to 10% of users
- [ ] **Day 3:** If < 2% crash rate, increase to 25%
- [ ] **Day 5:** If stable, increase to 50%
- [ ] **Day 7:** If stable, increase to 100%

**Rollback Plan:**
- [ ] Previous version APK available
- [ ] Rollback process documented
- [ ] Communication plan if rollback needed

**Monitoring During Rollout:**
- [ ] Watch crash rate (target: < 1%)
- [ ] Watch 1-star reviews
- [ ] Monitor ANR rate (target: < 0.5%)
- [ ] Check payment success rate (target: > 95%)
- [ ] Monitor API error rates

**Success Criteria:**
- Crash-free rate > 99%
- ANR rate < 0.5%
- Average rating > 4.0 stars
- Payment success rate > 95%
- No critical (P0) bugs reported

---

## Appendix A: Test Environment Setup

### Staging Environment
**API Base URL:** `https://api-staging.gansipur.com/v1`

**Test Accounts:**
```
User 1 (New User):
Email: test.user1@gansipur.com
Phone: +972-50-1111111
Password: TestPass123!

User 2 (User with History):
Email: test.user2@gansipur.com
Phone: +972-50-2222222
Password: TestPass123!
Order History: 15 orders

User 3 (VIP User):
Email: test.vip@gansipur.com
Phone: +972-50-3333333
Password: TestPass123!
Order History: 100+ orders
```

**Test Credit Cards (Sandbox):**
```
Visa Success:
Number: 4580 0000 0000 0000
Exp: 12/26
CVV: 123

Visa Declined:
Number: 4580 1111 1111 1111
Exp: 12/26
CVV: 123

MasterCard Success:
Number: 5326 0000 0000 0000
Exp: 12/26
CVV: 123

3D Secure Required:
Number: 4580 2222 2222 2222
Exp: 12/26
CVV: 123
```

**Test Locations:**
```
loc_tlv_staging - Tel Aviv Test Location
Coordinates: 32.0663, 34.7746
Status: Always open (for testing)

loc_jer_staging - Jerusalem Test Location
Coordinates: 31.7764, 35.2269
Status: Closed on Saturdays
```

---

## Appendix B: Testing Tools & Resources

**Required Tools:**
- Android Studio (latest stable)
- Android Device or Emulator (API 23-34)
- Charles Proxy (for network debugging)
- LeakCanary (for memory leak detection)
- Firebase Test Lab (cloud device testing)

**Recommended Tools:**
- OWASP ZAP (security testing)
- Burp Suite (API security testing)
- Postman (API testing)
- ADB (Android Debug Bridge)
- Scrcpy (device screen mirroring)

**Useful ADB Commands:**
```bash
# Clear app data
adb shell pm clear com.gansipur.android

# Grant location permission
adb shell pm grant com.gansipur.android android.permission.ACCESS_FINE_LOCATION

# Simulate network conditions
adb shell settings put global network_speed_type umts  # 3G

# Force stop app
adb shell am force-stop com.gansipur.android

# Install APK
adb install -r app-release.apk

# Capture logs
adb logcat > logs.txt

# Take screenshot
adb shell screencap /sdcard/screenshot.png
adb pull /sdcard/screenshot.png
```

---

## Appendix C: QA Metrics Dashboard

**Weekly Metrics to Track:**

| Metric | Target | Current | Trend |
|--------|--------|---------|-------|
| Test Pass Rate | > 95% | ___% | ↑/↓/→ |
| Automated Test Coverage | > 80% | ___% | ↑/↓/→ |
| Bugs Found (Total) | < 10/week | ___ | ↑/↓/→ |
| P0/P1 Bugs Open | 0 | ___ | ↑/↓/→ |
| Average Bug Fix Time | < 3 days | ___ days | ↑/↓/→ |
| Regression Bug Rate | < 5% | ___% | ↑/↓/→ |
| Crash-Free Rate | > 99% | ___% | ↑/↓/→ |
| ANR Rate | < 0.5% | ___% | ↑/↓/→ |

---

## Document Version History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2025-01-15 | QA Team Lead | Initial QA Strategy Document |

---

**End of QA Strategy Document**

*For questions or suggestions, contact: qa-team@gansipur.com*

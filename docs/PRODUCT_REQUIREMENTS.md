# Product Requirements Document (PRD)
# Android Gan Sipur Food Ordering App

**Document Version:** 1.0  
**Last Updated:** January 2025  
**Product Manager:** Product Manager Agent  
**Project Owner:** Gan Sipur

---

## Table of Contents

1. [Executive Summary](#1-executive-summary)
2. [Product Overview](#2-product-overview)
3. [User Personas](#3-user-personas)
4. [User Stories](#4-user-stories)
5. [Feature Specifications](#5-feature-specifications)
6. [API Requirements](#6-api-requirements)
7. [Edge Cases & Error Scenarios](#7-edge-cases--error-scenarios)
8. [Non-Functional Requirements](#8-non-functional-requirements)
9. [Success Metrics](#9-success-metrics)
10. [Release Roadmap](#10-release-roadmap)

---

## 1. Executive Summary

### 1.1 Product Vision

The Android Gan Sipur app provides customers with a seamless mobile experience to discover nearby Gan Sipur restaurant locations, browse menus, view operating hours, place orders, and quickly reorder favorite meals. The app prioritizes convenience through location-based services, order history, and integrated payment solutions.

### 1.2 Business Goals

- **Increase Order Volume**: Make ordering faster and easier for returning customers
- **Customer Retention**: Personalized experience through order history and quick reorder
- **Market Expansion**: Reach mobile-first customers who prefer apps over websites
- **Operational Efficiency**: Reduce phone orders with streamlined digital ordering
- **Multi-Location Support**: Scale to support Gan Sipur's growing number of locations

### 1.3 Target Audience

- **Primary**: Ages 25-45, urban professionals, families
- **Geographic**: Israel (initial), with Hebrew and English support
- **Behavior**: Frequent food delivery/takeout customers, mobile-savvy
- **Device**: Android 6.0+ (API 23+) devices

---

## 2. Product Overview

### 2.1 Core Value Proposition

**"Find your nearest Gan Sipur, order your favorites, and reorder in seconds."**

The app eliminates friction in the ordering process by:
- Automatically finding the nearest restaurant location
- Displaying real-time opening hours before the user invests time in ordering
- Saving order history for one-tap reordering
- Securely storing payment information for fast checkout
- Providing direct contact channels for support

### 2.2 Key Differentiators

1. **Location Intelligence**: GPS-based nearest location finder with distance calculation
2. **Time-Aware**: Real-time opening hours prevent wasted orders to closed locations
3. **Memory**: Complete order history with quick reorder functionality
4. **Speed**: Pre-filled payment and address information for repeat customers
5. **Support**: Direct phone and WhatsApp integration for each location

---

## 3. User Personas

### Persona 1: Sarah - The Busy Professional

**Demographics:**
- Age: 32
- Occupation: Software Engineer
- Location: Tel Aviv
- Tech Savvy: High

**Goals:**
- Quick lunch ordering during work breaks
- Minimal time spent on ordering process
- Consistent, reliable experience

**Pain Points:**
- Limited time to browse menus
- Forgets what she ordered last time
- Uncertainty about restaurant hours

**How App Helps:**
- Quick reorder from history
- Saved payment information
- Real-time hours display

---

### Persona 2: David - The Family Organizer

**Demographics:**
- Age: 41
- Occupation: Teacher
- Location: Jerusalem
- Family: Spouse + 2 kids
- Tech Savvy: Medium

**Goals:**
- Order dinner for family on busy weeknights
- Find Gan Sipur locations when traveling
- Contact restaurant for special requests

**Pain Points:**
- Doesn't remember past successful orders
- Needs to verify hours before traveling to location
- Sometimes needs to speak with restaurant staff

**How App Helps:**
- Order history with family favorites
- Location finder when away from home
- Integrated phone/WhatsApp support

---

### Persona 3: Maya - The First-Time Customer

**Demographics:**
- Age: 26
- Occupation: Marketing Coordinator
- Location: Haifa
- Tech Savvy: High

**Goals:**
- Discover new food options nearby
- Easy first-time ordering experience
- Understand what Gan Sipur offers

**Pain Points:**
- Doesn't know if there's a location nearby
- Uncertain about restaurant quality/offerings
- New to the ordering process

**How App Helps:**
- GPS-based location discovery
- Clear menu with images and descriptions
- Simple onboarding flow

---

## 4. User Stories

### 4.1 Location Services

#### Story 4.1.1: Find Nearest Location
**As a** hungry customer  
**I want to** automatically see the nearest Gan Sipur location  
**So that** I know where to pick up my order or if delivery is available

**Acceptance Criteria:**
- [ ] App requests location permission on first launch
- [ ] Displays distance to nearest location in kilometers
- [ ] Shows estimated travel time
- [ ] Updates location if user moves significantly (>1km)
- [ ] Shows map with location marker
- [ ] Provides "Get Directions" button (opens Google Maps)

**Priority:** Must-have (P0)  
**Dependencies:** GPS permissions, Google Maps integration  
**Estimated Effort:** 8 hours

---

#### Story 4.1.2: View All Locations
**As a** traveling customer  
**I want to** see all Gan Sipur locations sorted by distance  
**So that** I can choose the most convenient one

**Acceptance Criteria:**
- [ ] List view of all locations with addresses
- [ ] Sorted by distance (nearest first)
- [ ] Each location shows: name, address, distance, current status (open/closed)
- [ ] Tap location to see details
- [ ] Search/filter locations by city

**Priority:** Must-have (P0)  
**Dependencies:** Location services API  
**Estimated Effort:** 6 hours

---

#### Story 4.1.3: Handle Location Permission Denial
**As a** privacy-conscious user  
**I want to** use the app even if I deny location permission  
**So that** I can still order food manually

**Acceptance Criteria:**
- [ ] App doesn't crash if permission denied
- [ ] Shows manual location selector
- [ ] User can browse all locations
- [ ] Displays message explaining benefits of location access
- [ ] Option to re-enable permission in settings

**Priority:** Must-have (P0)  
**Dependencies:** None  
**Estimated Effort:** 4 hours

---

### 4.2 Opening Hours

#### Story 4.2.1: Display Real-Time Hours
**As a** customer planning to order  
**I want to** see if the restaurant is currently open  
**So that** I don't waste time ordering from a closed location

**Acceptance Criteria:**
- [ ] Shows "Open Now" or "Closed" badge prominently
- [ ] Displays today's hours (e.g., "Open until 10:00 PM")
- [ ] Shows next opening time if closed (e.g., "Opens tomorrow at 11:00 AM")
- [ ] Updates status in real-time (opens/closes while app is open)
- [ ] Visual indicator (green=open, red=closed, yellow=closing soon)

**Priority:** Must-have (P0)  
**Dependencies:** Real-time hours API  
**Estimated Effort:** 5 hours

---

#### Story 4.2.2: View Weekly Schedule
**As a** customer planning ahead  
**I want to** see the full week's hours for a location  
**So that** I can plan when to order

**Acceptance Criteria:**
- [ ] Tap "View Hours" to see full schedule
- [ ] Displays hours for each day of the week
- [ ] Highlights today's hours
- [ ] Shows special hours (holidays) if applicable
- [ ] Indicates days when closed

**Priority:** Should-have (P1)  
**Dependencies:** Hours API with weekly data  
**Estimated Effort:** 3 hours

---

#### Story 4.2.3: Handle Special Hours
**As a** customer during holidays  
**I want to** see special holiday hours  
**So that** I know if the restaurant is open

**Acceptance Criteria:**
- [ ] Shows special hours banner (e.g., "Holiday Hours")
- [ ] Displays modified hours clearly
- [ ] Shows reason if provided (e.g., "Closed for Passover")
- [ ] Updates automatically based on date

**Priority:** Should-have (P1)  
**Dependencies:** Special hours API  
**Estimated Effort:** 4 hours

---

### 4.3 Order History

#### Story 4.3.1: View Past Orders
**As a** returning customer  
**I want to** see my complete order history  
**So that** I can remember what I ordered before

**Acceptance Criteria:**
- [ ] Orders listed in reverse chronological order (newest first)
- [ ] Each order shows: date, location, items, total price
- [ ] Order status displayed (completed, cancelled)
- [ ] Tap order to see full details
- [ ] Shows thumbnail images of items
- [ ] Infinite scroll or pagination for many orders

**Priority:** Must-have (P0)  
**Dependencies:** Backend order storage, user authentication  
**Estimated Effort:** 8 hours

---

#### Story 4.3.2: View Order Details
**As a** customer reviewing past orders  
**I want to** see complete details of a specific order  
**So that** I can verify what I received

**Acceptance Criteria:**
- [ ] Shows all items with quantities and prices
- [ ] Displays special instructions if any
- [ ] Shows delivery/pickup address
- [ ] Displays payment method used
- [ ] Shows order timestamp and completion time
- [ ] Includes restaurant location ordered from

**Priority:** Must-have (P0)  
**Dependencies:** Order history API  
**Estimated Effort:** 4 hours

---

#### Story 4.3.3: Search Order History
**As a** frequent customer with many orders  
**I want to** search my order history  
**So that** I can find specific past orders

**Acceptance Criteria:**
- [ ] Search bar at top of order history
- [ ] Search by item name
- [ ] Search by date range
- [ ] Search by location
- [ ] Filter by order status
- [ ] Shows "No results" message gracefully

**Priority:** Nice-to-have (P2)  
**Dependencies:** Order history API with search  
**Estimated Effort:** 6 hours

---

### 4.4 Quick Reorder

#### Story 4.4.1: One-Tap Reorder
**As a** customer who found a meal I love  
**I want to** reorder my exact previous order with one tap  
**So that** I can save time

**Acceptance Criteria:**
- [ ] "Reorder" button on each past order
- [ ] Taps button → adds all items to cart
- [ ] Shows confirmation toast/snackbar
- [ ] Navigates to cart for review
- [ ] Preserves quantities and customizations

**Priority:** Must-have (P0)  
**Dependencies:** Order history, cart functionality  
**Estimated Effort:** 5 hours

---

#### Story 4.4.2: Modify Reorder Before Checkout
**As a** customer reordering  
**I want to** modify items before completing the order  
**So that** I can adjust quantities or add new items

**Acceptance Criteria:**
- [ ] Cart shows all reordered items
- [ ] Can change quantities
- [ ] Can remove items
- [ ] Can add new items from menu
- [ ] Can apply different special instructions
- [ ] Recalculates total automatically

**Priority:** Must-have (P0)  
**Dependencies:** Cart management  
**Estimated Effort:** 4 hours

---

#### Story 4.4.3: Handle Discontinued Items
**As a** customer reordering old items  
**I want to** be notified if items are no longer available  
**So that** I'm not surprised at checkout

**Acceptance Criteria:**
- [ ] Shows warning if any items unavailable
- [ ] Lists which items are discontinued
- [ ] Suggests similar alternatives if possible
- [ ] Allows continuing with available items only
- [ ] Adjusts total price accordingly

**Priority:** Must-have (P0)  
**Dependencies:** Menu availability API  
**Estimated Effort:** 6 hours

---

### 4.5 Payment

#### Story 4.5.1: Add Credit Card
**As a** new customer  
**I want to** securely add my credit card  
**So that** I can pay for orders

**Acceptance Criteria:**
- [ ] Credit card input form with validation
- [ ] Fields: card number, expiry date, CVV, cardholder name
- [ ] Real-time validation (card number format, expiry date)
- [ ] Displays card type icon (Visa, Mastercard, etc.)
- [ ] Secure HTTPS connection
- [ ] Card data never stored locally in plain text
- [ ] Shows "Saved" confirmation after success

**Priority:** Must-have (P0)  
**Dependencies:** Payment gateway integration (PCI compliance required)  
**Estimated Effort:** 10 hours

---

#### Story 4.5.2: Save Multiple Payment Methods
**As a** customer with multiple cards  
**I want to** save multiple payment methods  
**So that** I can choose which card to use

**Acceptance Criteria:**
- [ ] Can add multiple cards
- [ ] Each card shown with last 4 digits only
- [ ] Set one as default payment method
- [ ] Delete saved cards
- [ ] Edit card nickname (optional)
- [ ] Verify CVV when using saved card

**Priority:** Should-have (P1)  
**Dependencies:** Payment gateway API  
**Estimated Effort:** 6 hours

---

#### Story 4.5.3: Select Payment at Checkout
**As a** customer checking out  
**I want to** choose my payment method  
**So that** I can pay with my preferred card

**Acceptance Criteria:**
- [ ] Shows all saved payment methods
- [ ] Default card pre-selected
- [ ] Option to add new card during checkout
- [ ] Shows card icons for recognition
- [ ] CVV required for security
- [ ] "Pay" button processes payment

**Priority:** Must-have (P0)  
**Dependencies:** Payment processing  
**Estimated Effort:** 5 hours

---

#### Story 4.5.4: Handle Payment Failures
**As a** customer with a declined payment  
**I want to** understand why payment failed  
**So that** I can fix the issue

**Acceptance Criteria:**
- [ ] Shows clear error message (e.g., "Card declined")
- [ ] Suggests actions (check card details, try another card)
- [ ] Allows retrying with same card
- [ ] Allows switching to different card
- [ ] Order remains in cart (not lost)
- [ ] Logs failure for support purposes

**Priority:** Must-have (P0)  
**Dependencies:** Payment gateway error codes  
**Estimated Effort:** 4 hours

---

### 4.6 Support Contacts

#### Story 4.6.1: Call Restaurant
**As a** customer with questions  
**I want to** call the restaurant directly  
**So that** I can speak with staff

**Acceptance Criteria:**
- [ ] Phone number displayed for each location
- [ ] "Call" button with phone icon
- [ ] Tapping button opens dialer with number pre-filled
- [ ] Works on devices with phone capability
- [ ] Graceful handling if no phone app available

**Priority:** Must-have (P0)  
**Dependencies:** Phone number in location API  
**Estimated Effort:** 2 hours

---

#### Story 4.6.2: WhatsApp Contact
**As a** customer preferring messaging  
**I want to** contact the restaurant via WhatsApp  
**So that** I can communicate asynchronously

**Acceptance Criteria:**
- [ ] WhatsApp button with icon
- [ ] Opens WhatsApp app with restaurant number
- [ ] Pre-filled message template (optional): "Hi, I have a question about my order..."
- [ ] Falls back to WhatsApp web if app not installed
- [ ] Shows error if WhatsApp unavailable

**Priority:** Should-have (P1)  
**Dependencies:** WhatsApp deep linking  
**Estimated Effort:** 3 hours

---

#### Story 4.6.3: Support for Specific Orders
**As a** customer with an issue  
**I want to** contact support about a specific order  
**So that** staff can help me quickly

**Acceptance Criteria:**
- [ ] "Get Help" button on order details screen
- [ ] Opens contact options (call or WhatsApp)
- [ ] Includes order number in WhatsApp message
- [ ] Shows order details for reference
- [ ] Logs support contact for tracking

**Priority:** Should-have (P1)  
**Dependencies:** Order ID system  
**Estimated Effort:** 4 hours

---

### 4.7 Multi-Location Management

#### Story 4.7.1: Switch Between Locations
**As a** customer who visits different locations  
**I want to** easily switch between restaurant locations  
**So that** I can order from different places

**Acceptance Criteria:**
- [ ] Location selector in app header/menu
- [ ] Shows currently selected location
- [ ] Tap to see all locations
- [ ] Select new location updates menu and hours
- [ ] Cart warns if items incompatible with new location
- [ ] Remembers last used location

**Priority:** Must-have (P0)  
**Dependencies:** Multi-location API  
**Estimated Effort:** 7 hours

---

#### Story 4.7.2: Location-Specific Menus
**As a** customer at a specific location  
**I want to** see only items available at that location  
**So that** I don't order unavailable items

**Acceptance Criteria:**
- [ ] Menu filtered by selected location
- [ ] Shows location name on menu screen
- [ ] Items show availability status
- [ ] Unavailable items grayed out or hidden
- [ ] Location change reloads menu

**Priority:** Must-have (P0)  
**Dependencies:** Location-aware menu API  
**Estimated Effort:** 5 hours

---

#### Story 4.7.3: Favorite Locations
**As a** frequent customer  
**I want to** mark my favorite locations  
**So that** I can quickly access them

**Acceptance Criteria:**
- [ ] "Star" icon to favorite a location
- [ ] Favorites shown at top of location list
- [ ] Can unfavorite by tapping star again
- [ ] Synced to user account
- [ ] Shows favorite indicator on location cards

**Priority:** Nice-to-have (P2)  
**Dependencies:** User preferences API  
**Estimated Effort:** 4 hours

---

## 5. Feature Specifications

### 5.1 Location-Based Services

#### 5.1.1 GPS Integration

**Technical Requirements:**
- Use Android Location Services API
- Request `ACCESS_FINE_LOCATION` permission for precise location
- Fallback to `ACCESS_COARSE_LOCATION` if fine location denied
- Implement location caching (5-minute cache)
- Update location in background when app active

**Distance Calculation:**
- Use Haversine formula for distance calculation
- Display in kilometers (primary) and meters (< 1km)
- Show distance with 1 decimal place (e.g., "2.3 km")

**Map Integration:**
- Integrate Google Maps SDK for Android
- Show restaurant markers on map
- Center map on user location
- "Get Directions" opens Google Maps with destination pre-filled

**Performance:**
- Location update within 2 seconds
- Map rendering within 3 seconds
- Smooth map interactions (60fps)

---

#### 5.1.2 Nearest Location Logic

**Algorithm:**
1. Get user's current latitude/longitude
2. Query all active restaurant locations from API
3. Calculate distance to each location
4. Sort by distance (ascending)
5. Select closest location as default
6. Cache result for session

**Edge Cases:**
- No locations within 50km → Show "No nearby locations" message
- Multiple locations equidistant → Show all with same distance
- User location unavailable → Prompt for manual selection
- Location services disabled → Show manual city selector

---

### 5.2 Opening Hours System

#### 5.2.1 Data Structure

```json
{
  "location_id": "gan-sipur-tlv-1",
  "regular_hours": {
    "sunday": { "open": "11:00", "close": "22:00" },
    "monday": { "open": "11:00", "close": "22:00" },
    "tuesday": { "open": "11:00", "close": "22:00" },
    "wednesday": { "open": "11:00", "close": "22:00" },
    "thursday": { "open": "11:00", "close": "23:00" },
    "friday": { "open": "11:00", "close": "15:00" },
    "saturday": { "closed": true }
  },
  "special_hours": [
    {
      "date": "2025-04-23",
      "reason": "Passover",
      "status": "closed"
    }
  ],
  "timezone": "Asia/Jerusalem"
}
```

#### 5.2.2 Real-Time Status Logic

**Algorithm:**
1. Get current time in location's timezone
2. Check for special hours on current date
3. If special hours exist, use those
4. Otherwise, use regular hours for day of week
5. Compare current time with open/close times
6. Determine status: Open, Closed, Closing Soon (<30 min)

**Display Rules:**
- **Open Now**: Green badge, "Open until [close_time]"
- **Closed**: Red badge, "Opens [next_open_day] at [open_time]"
- **Closing Soon**: Yellow badge, "Closes in [minutes] minutes"

**Refresh Frequency:**
- Check status every 1 minute when app is active
- Update UI immediately when status changes

---

### 5.3 Order History

#### 5.3.1 Storage

**Backend Storage:**
- Store all orders in backend database
- Associate with user account (user_id)
- Index by user_id and order_date for fast queries

**Local Cache:**
- Cache last 20 orders locally using SQLite
- Sync with backend on app launch
- Clear cache on logout

**Data Retention:**
- Keep orders indefinitely (user can delete)
- Soft delete (keep in database, hide from UI)

#### 5.3.2 Display Format

**List View:**
```
┌─────────────────────────────────────┐
│ [Image] Hummus Bowl + 3 more items  │
│         Jan 15, 2025 • Gan Sipur TLV│
│         ₪85.00 • Completed          │
│         [Reorder Button]            │
└─────────────────────────────────────┘
```

**Detail View:**
```
Order #12345
January 15, 2025 at 12:30 PM

Items:
  1x Hummus Bowl                 ₪28.00
  2x Falafel Plate               ₪48.00
  1x Tahini Sauce                ₪5.00
  1x Soft Drink                  ₪4.00

Subtotal                         ₪85.00
Delivery Fee                     ₪10.00
Total                            ₪95.00

Delivered to:
123 Rothschild Blvd, Tel Aviv

Payment: Visa ending in 1234
Status: Completed
```

---

### 5.4 Quick Reorder

#### 5.4.1 Reorder Flow

**User Journey:**
1. User taps "Reorder" on past order
2. System validates all items still available
3. If items unavailable → Show warning dialog
4. Add available items to cart
5. Navigate to cart screen
6. User reviews and modifies if needed
7. Proceed to checkout

**Item Validation:**
- Check each item against current menu
- Check if item marked as "out of stock"
- Check if item price changed (warn user)
- Check if customizations still valid

**Conflict Resolution:**
- If item discontinued → Show substitution suggestions
- If price increased → Show price difference
- If customization invalid → Remove customization, notify user

---

### 5.5 Payment Integration

#### 5.5.1 Payment Gateway Selection

**Recommended Gateways for Israel:**
1. **Tranzila** (Primary)
   - Popular in Israel
   - PCI DSS Level 1 certified
   - Supports major Israeli cards (Isracard, Cal, Leumi Card)
   - Android SDK available

2. **PayPal Braintree** (Alternative)
   - International standard
   - Strong fraud protection
   - Supports multiple currencies
   - Well-documented SDK

3. **Stripe** (Fallback)
   - Developer-friendly
   - Growing Israel support
   - Modern API

**Recommendation:** Use Tranzila as primary gateway with Stripe as backup.

#### 5.5.2 PCI Compliance

**Security Requirements:**
- Never store CVV codes
- Use payment gateway's tokenization
- Store only card tokens, not actual card numbers
- Transmit all card data over HTTPS
- Implement certificate pinning
- Use Android Keystore for token storage
- Comply with PCI DSS SAQ A (merchant not handling card data)

**Implementation:**
- Use gateway's hosted payment page or SDK
- Card data goes directly to gateway, not through app backend
- App receives only token in response
- Token used for future charges

---

#### 5.5.3 Payment Flow

**First-Time Payment:**
1. User enters card details in secure form
2. App validates format (Luhn algorithm)
3. Send card data to payment gateway via SDK
4. Gateway returns token
5. Store token with last 4 digits and card type
6. Process payment using token
7. Return success/failure to user

**Returning Customer:**
1. Show saved cards (last 4 digits only)
2. User selects card
3. User enters CVV for verification
4. Process payment using stored token + CVV
5. Return success/failure to user

**Error Handling:**
- Insufficient funds → "Card declined - insufficient funds"
- Invalid card → "Card details are invalid"
- Expired card → "Card has expired"
- Network error → "Connection error - please try again"
- All errors allow retry

---

### 5.6 Contact Methods

#### 5.6.1 Phone Integration

**Implementation:**
```dart
// Android Intent to make phone call
Intent intent = Intent(Intent.ACTION_DIAL);
intent.setData(Uri.parse("tel:+972501234567"));
startActivity(intent);
```

**Features:**
- Display formatted phone number (e.g., "050-123-4567")
- Tap to open dialer with number pre-filled
- User controls actual call initiation

---

#### 5.6.2 WhatsApp Deep Linking

**Implementation:**
```dart
// WhatsApp deep link
String phoneNumber = "972501234567"; // Remove + and dashes
String message = Uri.encodeComponent("Hi, I have a question about order #12345");
String url = "https://wa.me/$phoneNumber?text=$message";

// Open WhatsApp
Intent intent = Intent(Intent.ACTION_VIEW);
intent.setData(Uri.parse(url));
startActivity(intent);
```

**Features:**
- Pre-filled message template
- Include order number when relevant
- Fallback to WhatsApp Web if app not installed
- Graceful error if WhatsApp unavailable

---

### 5.7 Multi-Location Architecture

#### 5.7.1 Location Selection State

**State Management:**
- Store selected location in app state (Provider/Riverpod)
- Persist last selected location to local storage
- Sync with backend to know user's location preferences

**Location Switching:**
- Clear cart when switching locations (or warn user)
- Reload menu for new location
- Update hours display
- Update contact information

#### 5.7.2 Location-Specific Data

**Menu Variations:**
- Each location may have different menu items
- Items may have different prices per location
- Items may have different availability
- Filter menu by location_id when fetching

**Hours Variations:**
- Each location has independent hours
- Special hours per location
- Timezone handling for different regions

---

## 6. API Requirements

### 6.1 Required Endpoints

#### 6.1.1 Locations API

**GET /api/v1/locations**
- Returns list of all active restaurant locations
- Response includes: id, name, address, coordinates, phone, WhatsApp, hours

```json
{
  "locations": [
    {
      "id": "gan-sipur-tlv-1",
      "name": "Gan Sipur Tel Aviv",
      "address": {
        "street": "Rothschild Blvd 123",
        "city": "Tel Aviv",
        "postal_code": "6688123",
        "country": "Israel"
      },
      "coordinates": {
        "latitude": 32.0663,
        "longitude": 34.7746
      },
      "phone": "+972-50-123-4567",
      "whatsapp": "+972-50-123-4567",
      "hours": { /* hours object */ },
      "status": "active"
    }
  ]
}
```

**GET /api/v1/locations/{location_id}**
- Returns details for specific location
- Same structure as above

---

#### 6.1.2 Opening Hours API

**GET /api/v1/locations/{location_id}/hours**
- Returns opening hours for location
- Includes regular hours and special hours

```json
{
  "location_id": "gan-sipur-tlv-1",
  "regular_hours": {
    "sunday": { "open": "11:00", "close": "22:00" },
    /* ... other days ... */
  },
  "special_hours": [
    {
      "date": "2025-04-23",
      "reason": "Passover",
      "status": "closed"
    }
  ],
  "timezone": "Asia/Jerusalem",
  "current_status": {
    "is_open": true,
    "closes_at": "22:00",
    "next_open": null
  }
}
```

**GET /api/v1/locations/{location_id}/hours/current**
- Returns only current open/closed status
- Lightweight endpoint for frequent polling

---

#### 6.1.3 Menu API

**GET /api/v1/locations/{location_id}/menu**
- Returns menu items for specific location
- Includes categories, items, prices, images

```json
{
  "location_id": "gan-sipur-tlv-1",
  "categories": [
    {
      "id": "cat-1",
      "name": "Main Dishes",
      "order": 1
    }
  ],
  "items": [
    {
      "id": "item-123",
      "name": "Hummus Bowl",
      "description": "Fresh hummus with chickpeas, tahini, and olive oil",
      "price": 28.00,
      "currency": "ILS",
      "category_id": "cat-1",
      "image_url": "https://cdn.gansipur.com/items/hummus-bowl.jpg",
      "available": true,
      "options": [
        {
          "id": "opt-1",
          "name": "Add Falafel",
          "price": 5.00
        }
      ]
    }
  ]
}
```

---

#### 6.1.4 User Authentication API

**POST /api/v1/auth/register**
- Creates new user account
- Request body: name, email, phone, password
- Returns: user object + auth token

**POST /api/v1/auth/login**
- Authenticates user
- Request body: email/phone + password
- Returns: user object + auth token

**POST /api/v1/auth/logout**
- Invalidates auth token
- Requires auth token in header

---

#### 6.1.5 Order History API

**GET /api/v1/users/{user_id}/orders**
- Returns user's order history
- Supports pagination (page, per_page)
- Supports filtering (status, date_from, date_to)

```json
{
  "orders": [
    {
      "id": "order-12345",
      "order_number": "12345",
      "location_id": "gan-sipur-tlv-1",
      "location_name": "Gan Sipur Tel Aviv",
      "status": "completed",
      "items": [
        {
          "item_id": "item-123",
          "name": "Hummus Bowl",
          "quantity": 1,
          "price": 28.00,
          "options": []
        }
      ],
      "subtotal": 85.00,
      "delivery_fee": 10.00,
      "total": 95.00,
      "currency": "ILS",
      "created_at": "2025-01-15T12:30:00Z",
      "completed_at": "2025-01-15T13:15:00Z"
    }
  ],
  "pagination": {
    "page": 1,
    "per_page": 20,
    "total": 47
  }
}
```

**GET /api/v1/orders/{order_id}**
- Returns details for specific order

---

#### 6.1.6 Order Placement API

**POST /api/v1/orders**
- Creates new order
- Request body: location_id, items, delivery_address, payment_token

```json
{
  "location_id": "gan-sipur-tlv-1",
  "items": [
    {
      "item_id": "item-123",
      "quantity": 2,
      "options": ["opt-1"]
    }
  ],
  "delivery_address": {
    "street": "Rothschild 123",
    "city": "Tel Aviv",
    "postal_code": "6688123",
    "floor": "3",
    "apartment": "12"
  },
  "special_instructions": "No onions please",
  "payment_token": "tok_1234567890"
}
```

**Response:**
```json
{
  "order_id": "order-12345",
  "order_number": "12345",
  "status": "confirmed",
  "estimated_delivery": "2025-01-15T13:30:00Z",
  "total": 95.00
}
```

---

#### 6.1.7 Payment API

**POST /api/v1/payment/tokenize**
- Tokenizes credit card (via gateway)
- Should use payment gateway's SDK directly
- Backend stores token only

**POST /api/v1/payment/charge**
- Charges payment method
- Request: order_id, payment_token, amount
- Returns: transaction_id, status

**GET /api/v1/users/{user_id}/payment_methods**
- Returns saved payment methods
- Shows only last 4 digits and card type

**DELETE /api/v1/users/{user_id}/payment_methods/{method_id}**
- Deletes saved payment method

---

### 6.2 API Design Requirements

**Authentication:**
- Use JWT tokens
- Include token in `Authorization: Bearer {token}` header
- Tokens expire after 30 days
- Refresh token mechanism

**Rate Limiting:**
- 100 requests per minute per user
- 1000 requests per minute per IP
- Return 429 Too Many Requests when exceeded

**Error Format:**
```json
{
  "error": {
    "code": "INVALID_ITEM",
    "message": "One or more items in your cart are no longer available",
    "details": {
      "unavailable_items": ["item-456"]
    }
  }
}
```

**Versioning:**
- Use URL versioning (/api/v1/)
- Maintain backward compatibility
- Deprecation warnings in headers

---

## 7. Edge Cases & Error Scenarios

### 7.1 Location Services

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| User far from any location (>50km) | Show "No nearby locations" + manual location selector | P0 |
| GPS disabled | Prompt to enable GPS + offer manual selector | P0 |
| Location permission denied | Show manual location list, explain benefits of GPS | P0 |
| Multiple locations equidistant | Show all with same distance, let user choose | P1 |
| User location keeps changing (in vehicle) | Cache location for 5 minutes, don't update constantly | P1 |
| GPS accuracy low | Show warning "Location may be inaccurate" | P2 |

---

### 7.2 Opening Hours

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| Restaurant closed when browsing menu | Show prominent "Closed Now" banner | P0 |
| Restaurant closes during order process | Warn user before checkout, offer to place for next day | P0 |
| Special hours data missing/invalid | Fall back to regular hours + log warning | P0 |
| Timezone mismatch | Always use location's timezone for hours | P0 |
| Order placed 5 minutes before closing | Allow but warn "Restaurant closing soon" | P1 |
| Holiday hours not defined | Show regular hours + note "Hours may vary on holidays" | P2 |

---

### 7.3 Order History

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| No order history (new user) | Show friendly empty state with "Start ordering!" CTA | P0 |
| Historical order with discontinued items | Show items as "No longer available" when reordering | P0 |
| Order from closed/moved location | Show location as "Closed" in order details | P1 |
| Price changes since last order | Show old price + new price when reordering | P1 |
| Very old orders (>1 year) | Still display, add "Ordered [time] ago" label | P2 |
| Failed order in history | Show as "Cancelled" with reason if available | P1 |

---

### 7.4 Quick Reorder

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| All items discontinued | Show error "None of these items are available anymore" | P0 |
| Some items discontinued | Show warning list + offer to continue with available items | P0 |
| Items exist but currently out of stock | Show "Temporarily out of stock" + offer alternatives | P0 |
| Price increased significantly (>20%) | Show warning "Prices have changed" with details | P1 |
| Customization no longer valid | Remove customization, notify user, allow re-adding | P1 |
| Different location selected | Warn "Items may differ at this location" | P0 |

---

### 7.5 Payment

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| Payment declined | Show error, suggest trying another card or verifying details | P0 |
| Card expired | Detect before submitting, prompt to update card | P0 |
| Network timeout during payment | Show "Processing..." don't double-charge, check status with backend | P0 |
| Payment gateway down | Show "Payment temporarily unavailable" + contact info | P0 |
| Invalid CVV | Show error on CVV field, allow retry | P0 |
| 3D Secure required | Redirect to 3D Secure flow, return to app after | P0 |
| Saved card deleted by backend | Remove from local cache, show error gracefully | P1 |

---

### 7.6 Network & Connectivity

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| No internet connection | Show offline banner, cache data, allow browsing cached menu | P0 |
| Slow connection | Show loading indicators, timeout after 30 seconds | P0 |
| Connection lost during checkout | Save cart state, allow resuming when connection restored | P0 |
| API server down | Show maintenance message, allow browsing cached data | P0 |
| Partial data loading failure | Load what's available, show error for missing sections | P1 |

---

### 7.7 Multi-Location

| Scenario | Expected Behavior | Priority |
|----------|-------------------|----------|
| Switch location with items in cart | Warn "Your cart will be cleared", require confirmation | P0 |
| Location goes offline/inactive | Show "This location is temporarily unavailable" | P0 |
| Menu differs significantly between locations | Always reload menu when switching locations | P0 |
| User orders from Location A, then opens app near Location B | Show nearest location (B) but keep last order's location in history | P1 |

---

## 8. Non-Functional Requirements

### 8.1 Performance

**App Launch:**
- Cold start: < 3 seconds
- Warm start: < 1 second
- Splash screen shown during load

**Screen Loading:**
- Menu screen: < 2 seconds
- Order history: < 1.5 seconds
- Cached data: instant

**API Response Times:**
- Location data: < 500ms
- Menu data: < 1 second
- Order placement: < 2 seconds

**Scrolling:**
- 60fps for smooth scrolling
- Lazy loading for long lists
- Image loading shouldn't block UI

---

### 8.2 Security

**Data Protection:**
- All API calls over HTTPS only
- Certificate pinning for sensitive endpoints
- No sensitive data in logs
- Secure local storage using Android Keystore

**Authentication:**
- JWT tokens with expiration
- Tokens stored securely (EncryptedSharedPreferences)
- Automatic token refresh
- Secure logout (clear all local data)

**Payment Security:**
- PCI DSS compliance (SAQ A level)
- Never store full card numbers
- CVV never stored
- Use payment gateway tokenization

**Code Security:**
- ProGuard/R8 obfuscation for release builds
- No hardcoded API keys
- Environment-specific configuration

---

### 8.3 Accessibility

**Visual:**
- Support Android TalkBack
- Minimum contrast ratio 4.5:1
- Scalable text (support Android font size settings)
- Clear focus indicators

**Touch:**
- Minimum touch target: 48x48 dp
- Spacing between buttons: 8dp minimum
- Support for large text mode

**Content:**
- Alt text for all images
- Meaningful labels for interactive elements
- Clear error messages
- Visual AND auditory feedback

---

### 8.4 Localization

**Languages:**
- Hebrew (primary)
- English (secondary)
- RTL support for Hebrew

**Formats:**
- Currency: ILS (₪)
- Date: DD/MM/YYYY
- Time: 24-hour format
- Phone: +972 format

**Text:**
- All UI text externalized to strings.xml
- Support for different string lengths
- Number/currency formatting per locale

---

### 8.5 Compatibility

**Android Versions:**
- Minimum: Android 6.0 (API 23)
- Target: Android 14 (API 34)
- Support 95%+ of active Android devices

**Screen Sizes:**
- Phones: 4.5" to 7"
- Tablets: 7" to 12" (responsive layout)
- Foldables: Support unfolding/folding

**Network:**
- WiFi and cellular data
- 3G minimum (optimize for slower connections)
- Offline mode for browsing

---

### 8.6 Reliability

**Uptime:**
- App should handle backend downtime gracefully
- Cache critical data for offline access
- Retry failed requests automatically

**Error Handling:**
- No crashes (target: <0.1% crash-free sessions)
- Graceful degradation
- Clear error messages
- Automatic error reporting (Firebase Crashlytics)

**Data Integrity:**
- Validate all user input
- Prevent duplicate orders
- Confirm order placement
- Sync order history regularly

---

## 9. Success Metrics

### 9.1 User Engagement

**Key Metrics:**
- Daily Active Users (DAU)
- Monthly Active Users (MAU)
- DAU/MAU ratio (target: >20%)
- Average session duration (target: >3 minutes)
- Sessions per user per day (target: >1.5)

**Order Metrics:**
- Orders per user per month (target: >2)
- Reorder rate (target: >40%)
- Cart abandonment rate (target: <30%)
- Average order value (track trend)

---

### 9.2 Feature Usage

**Location Services:**
- % users who enable location permission (target: >70%)
- % users who use "Find Nearest Location" (target: >60%)
- Average distance of orders from user location

**Order History:**
- % returning users who view order history (target: >50%)
- % orders that are reorders (target: >30%)
- Time saved by quick reorder (measure)

**Payment:**
- % users who save payment method (target: >60%)
- % repeat orders using saved payment (target: >80%)
- Payment success rate (target: >95%)

---

### 9.3 Performance

**Technical Metrics:**
- App launch time (target: <3s)
- API response time (target: <1s)
- Crash-free sessions (target: >99.5%)
- ANR rate (target: <0.1%)

**User Experience:**
- Time to first order (new user) (target: <5 minutes)
- Time to reorder (returning user) (target: <30 seconds)
- Customer satisfaction score (target: >4.5/5)

---

### 9.4 Business Impact

**Revenue:**
- Total order volume (track growth)
- Average order value (track trend)
- Customer lifetime value (target: increase)

**Efficiency:**
- % phone orders (target: decrease as app usage increases)
- Support ticket volume (target: stable or decrease)
- Order accuracy (target: >98%)

---

## 10. Release Roadmap

### 10.1 MVP (Version 1.0) - Week 10

**Must-Have Features:**
- ✅ Location services (find nearest location)
- ✅ Opening hours display
- ✅ Basic menu browsing
- ✅ Shopping cart
- ✅ User authentication
- ✅ Order placement
- ✅ Basic payment integration
- ✅ Order history (last 10 orders)
- ✅ Quick reorder
- ✅ Phone contact

**Success Criteria:**
- Can complete full order flow
- Handles basic errors gracefully
- Passes Google Play Store review

---

### 10.2 Version 1.1 - Week 13

**Enhancements:**
- WhatsApp contact integration
- Multiple saved payment methods
- Order search/filter
- Favorite locations
- Weekly hours view
- Special hours handling
- Better error messages

---

### 10.3 Version 1.2 - Week 16

**Advanced Features:**
- Push notifications (order updates)
- Offline mode improvements
- Performance optimizations
- Analytics integration
- Promotional banners
- Loyalty program integration

---

### 10.4 Version 2.0 - Month 4+

**Future Considerations:**
- Order tracking (live status)
- Delivery driver tracking (GPS)
- In-app chat support
- Social login (Google, Facebook)
- Split payment
- Group orders
- Scheduled orders (order for later)
- Dietary preferences/filters

---

## Appendix A: Priority Definitions

**P0 - Must-Have:**
- Critical for MVP launch
- App cannot function without it
- Blocks user from completing core flow

**P1 - Should-Have:**
- Important but not critical
- Enhances user experience significantly
- Can be added in version 1.1

**P2 - Nice-to-Have:**
- Improves experience but not essential
- Can be deferred to future versions
- May be experimented with in beta

---

## Appendix B: Glossary

**Cart:** Collection of items user intends to order  
**Location:** Physical restaurant location  
**Menu Item:** Individual food item available for order  
**Order:** Completed purchase of items  
**Quick Reorder:** Feature to repeat past order with one tap  
**Special Hours:** Non-regular hours (holidays, events)  
**Token:** Secure representation of payment card  
**Reorder:** Recreating a previous order

---

**Document End**

_This PRD is a living document and will be updated as requirements evolve._
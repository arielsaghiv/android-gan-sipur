# User Experience & Edge Cases
# Android Gan Sipur App

**Version:** 1.0  
**Last Updated:** January 2025  
**Owner:** Product Manager & UX Team

---

## Table of Contents

1. [User Flows](#1-user-flows)
2. [Screen Wireframes](#2-screen-wireframes)
3. [Edge Cases & Error Scenarios](#3-edge-cases--error-scenarios)
4. [Offline Behavior](#4-offline-behavior)
5. [Performance Scenarios](#5-performance-scenarios)
6. [Accessibility Considerations](#6-accessibility-considerations)

---

## 1. User Flows

### 1.1 First-Time User Flow

```
1. App Launch
   └─> Splash Screen (2s)
       └─> Onboarding (3 screens)
           ├─> Screen 1: Welcome & Value Prop
           ├─> Screen 2: Location Features
           └─> Screen 3: Quick Reorder Features
               └─> Request Location Permission
                   ├─> [Granted] → Find Nearest Location → Home Screen
                   └─> [Denied] → Manual Location Selector → Home Screen
```

**Key Decisions:**
- Show onboarding only once
- Location permission crucial but not blocking
- Skip onboarding option available

---

### 1.2 Returning User - Browse & Order

```
1. App Launch
   └─> Show last selected location
       └─> Home Screen
           ├─> View Menu
           │   └─> Browse Categories
           │       └─> Select Item
           │           └─> Item Details
           │               └─> Add to Cart
           │                   └─> Continue Shopping OR Go to Cart
           └─> Go to Cart
               └─> Review Items
                   ├─> Adjust Quantities
                   ├─> Remove Items
                   └─> Proceed to Checkout
                       └─> Select/Confirm Address
                           └─> Select Payment Method
                               └─> Enter CVV
                                   └─> Review Order
                                       └─> Place Order
                                           ├─> [Success] → Order Confirmation
                                           └─> [Failed] → Error → Retry
```

**Time Target:** < 2 minutes from launch to order placed (for returning user)

---

### 1.3 Quick Reorder Flow

```
1. App Launch
   └─> Navigate to Order History
       └─> Find Previous Order
           └─> Tap "Reorder" Button
               └─> System Validates Items
                   ├─> [All Available] → Add to Cart → Go to Cart
                   ├─> [Some Unavailable] → Show Warning Dialog
                   │   └─> User Choice:
                   │       ├─> Continue with available items
                   │       └─> Cancel reorder
                   └─> [Price Changed] → Show Price Difference → Confirm
                       └─> Add to Cart → Go to Cart
                           └─> Proceed to Checkout (see above)
```

**Time Target:** < 30 seconds from launch to order placed

---

### 1.4 Location Discovery Flow

```
1. User Away from Home
   └─> Open App
       └─> App Detects New Location
           └─> Shows: "You're in [City]! Found [N] nearby locations"
               └─> User Taps "View Locations"
                   └─> Location List (sorted by distance)
                       └─> Select New Location
                           ├─> Menu Updates
                           ├─> Hours Update
                           └─> Contact Info Updates
                               └─> Continue Ordering
```

---

### 1.5 Payment Setup Flow

```
1. First Order Checkout
   └─> No Saved Payment Methods
       └─> "Add Payment Method" Screen
           └─> Enter Card Details
               ├─> Card Number (auto-detect type)
               ├─> Expiry Date (MM/YY)
               ├─> CVV
               └─> Cardholder Name
                   └─> Tap "Save Card"
                       └─> Tokenize with Payment Gateway
                           ├─> [Success] → Save Token → Return to Checkout
                           └─> [Failed] → Show Error → Allow Retry
```

---

## 2. Screen Wireframes

### 2.1 Home Screen

```
┌─────────────────────────────────────────┐
│  ☰  Gan Sipur           🔔  👤         │
├─────────────────────────────────────────┤
│                                         │
│  📍 Gan Sipur Tel Aviv - Rothschild    │
│     2.3 km away                         │
│     🟢 Open until 10:00 PM  [Change]   │
│                                         │
├─────────────────────────────────────────┤
│  🔍 Search menu items...                │
├─────────────────────────────────────────┤
│                                         │
│  🔥 Popular Items                       │
│  ┌─────────┐  ┌─────────┐  ┌─────────┐│
│  │[Image]  │  │[Image]  │  │[Image]  ││
│  │Hummus   │  │Falafel  │  │Shakshuka││
│  │₪28      │  │₪24      │  │₪32      ││
│  └─────────┘  └─────────┘  └─────────┘│
│                                         │
│  📋 Categories                          │
│  ├─ 🍽️ Main Dishes              →     │
│  ├─ 🥗 Salads                   →     │
│  ├─ 🍞 Sides                    →     │
│  └─ 🥤 Beverages                →     │
│                                         │
│  📦 Recent Orders                       │
│  ┌─────────────────────────────────────┤
│  │ Jan 10 • ₪95                       │
│  │ Hummus Bowl + 3 more   [Reorder]   │
│  └─────────────────────────────────────┤
│                                         │
└─────────────────────────────────────────┘
│ 🏠 Home  📋 Menu  🛒 Cart  👤 Profile  │
└─────────────────────────────────────────┘
```

---

### 2.2 Location Selector Screen

```
┌─────────────────────────────────────────┐
│  ←  Select Location                     │
├─────────────────────────────────────────┤
│  🔍 Search by city...                   │
├─────────────────────────────────────────┤
│  📍 Your Location: Tel Aviv             │
├─────────────────────────────────────────┤
│                                         │
│  Nearest Locations                      │
│                                         │
│  ☆ Gan Sipur TLV - Rothschild          │
│     Rothschild Blvd 123, Tel Aviv       │
│     🟢 Open • 2.3 km • 📞 WhatsApp     │
│     [Select Location]                   │
│  ─────────────────────────────────────  │
│  ☆ Gan Sipur TLV - Dizengoff           │
│     Dizengoff St 45, Tel Aviv           │
│     🔴 Closed • 4.1 km • 📞 WhatsApp   │
│     Opens tomorrow at 11:00 AM          │
│     [View Details]                      │
│  ─────────────────────────────────────  │
│  ☆ Gan Sipur Jerusalem - Mamilla       │
│     Mamilla Ave 8, Jerusalem            │
│     🟢 Open • 54.2 km • 📞 WhatsApp    │
│     [Select Location]                   │
│                                         │
└─────────────────────────────────────────┘
```

---

### 2.3 Order History Screen

```
┌─────────────────────────────────────────┐
│  ←  Order History               🔍      │
├─────────────────────────────────────────┤
│                                         │
│  January 2025                           │
│  ┌─────────────────────────────────────┤
│  │ [📷] Hummus Bowl + 3 more           │
│  │      Jan 15 • Gan Sipur TLV         │
│  │      ₪95.00 • ✓ Completed           │
│  │      [Reorder]    [Details]         │
│  └─────────────────────────────────────┤
│  ┌─────────────────────────────────────┤
│  │ [📷] Falafel Plate + 2 more         │
│  │      Jan 10 • Gan Sipur TLV         │
│  │      ₪78.00 • ✓ Completed           │
│  │      [Reorder]    [Details]         │
│  └─────────────────────────────────────┤
│                                         │
│  December 2024                          │
│  ┌─────────────────────────────────────┤
│  │ [📷] Shakshuka + 1 more             │
│  │      Dec 28 • Gan Sipur JER         │
│  │      ₪65.00 • ✓ Completed           │
│  │      [Reorder]    [Details]         │
│  └─────────────────────────────────────┤
│                                         │
│  [Load More Orders]                     │
│                                         │
└─────────────────────────────────────────┘
│ 🏠 Home  📋 Menu  🛒 Cart  👤 Profile  │
└─────────────────────────────────────────┘
```

---

### 2.4 Cart Screen with Warning

```
┌─────────────────────────────────────────┐
│  ←  Your Cart                      🗑️   │
├─────────────────────────────────────────┤
│  ⚠️  Restaurant closes in 25 minutes   │
│      Complete your order soon!          │
├─────────────────────────────────────────┤
│                                         │
│  [📷] Hummus Bowl              ₪28.00  │
│       Add Falafel                       │
│       × 2              [-] [2] [+]      │
│       ───────────────────────   ₪66.00 │
│                                         │
│  [📷] Falafel Plate            ₪24.00  │
│       Extra tahini                      │
│       × 1              [-] [1] [+]      │
│       ───────────────────────   ₪29.00 │
│                                         │
├─────────────────────────────────────────┤
│  Subtotal                       ₪95.00 │
│  Delivery Fee                   ₪10.00 │
│  ─────────────────────────────────────  │
│  Total                         ₪105.00 │
├─────────────────────────────────────────┤
│                                         │
│  [Continue to Checkout]                 │
│                                         │
└─────────────────────────────────────────┘
```

---

## 3. Edge Cases & Error Scenarios

### 3.1 Location Services Edge Cases

#### 3.1.1 User Far from Any Location

**Scenario:**
- User is >50km from nearest Gan Sipur location

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  No Nearby Locations                    │
├─────────────────────────────────────────┤
│  😕                                     │
│                                         │
│  We couldn't find any Gan Sipur         │
│  locations near you.                    │
│                                         │
│  The nearest location is:               │
│  📍 Gan Sipur Tel Aviv - Rothschild    │
│     (54 km away)                        │
│                                         │
│  [View All Locations]                   │
│  [Browse Menu Anyway]                   │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Don't auto-select any location
- Show all locations sorted by distance
- Allow browsing menu from any location
- Warn at checkout if too far

---

#### 3.1.2 GPS Disabled

**Scenario:**
- User has GPS disabled in device settings

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  Location Services Disabled             │
├─────────────────────────────────────────┤
│  📍                                     │
│                                         │
│  Turn on location services to find      │
│  nearby Gan Sipur restaurants.          │
│                                         │
│  Benefits:                              │
│  • Find nearest location automatically  │
│  • See accurate distances               │
│  • Get better delivery estimates        │
│                                         │
│  [Enable Location]  [Select Manually]   │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Detect GPS availability on app launch
- Show friendly prompt with benefits
- "Enable Location" opens device settings
- "Select Manually" shows all locations
- Remember user choice (don't nag)

---

#### 3.1.3 Location Permission Denied

**Scenario:**
- User explicitly denies location permission

**Expected Behavior:**
1. Don't ask again automatically
2. Show manual location selector
3. Add persistent "Enable Location" button in settings
4. Function fully without location (just less convenient)

**UI Adaptation:**
- Show all locations without distances
- Sort alphabetically instead of by distance
- Hide "Nearest Location" features
- Remove map view

---

#### 3.1.4 Inaccurate GPS

**Scenario:**
- GPS accuracy >100 meters (e.g., indoors)

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Location may be inaccurate         │
│                                         │
│  We found these nearby locations:       │
│  (distances are approximate)            │
│                                         │
│  📍 Gan Sipur TLV - Rothschild         │
│     ~2-3 km away                        │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Check GPS accuracy from Location API
- Show warning if accuracy >100m
- Round distances more (e.g., "2-3 km" instead of "2.3 km")

---

### 3.2 Opening Hours Edge Cases

#### 3.2.1 Restaurant Closed During Ordering

**Scenario:**
- User browses menu, adds items, but restaurant closes before checkout

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Restaurant Now Closed              │
├─────────────────────────────────────────┤
│                                         │
│  Gan Sipur Tel Aviv closed while you    │
│  were ordering.                         │
│                                         │
│  Your cart has been saved.              │
│                                         │
│  Options:                               │
│  • Order from another location          │
│  • Schedule for tomorrow (opens 11 AM)  │
│  • Come back later                      │
│                                         │
│  [Find Other Locations]  [Schedule]     │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Check location status when user clicks "Checkout"
- Detect status changes in real-time (WebSocket or polling)
- Save cart state for 24 hours
- Offer to switch locations
- Future: Schedule order for next day

---

#### 3.2.2 Closing Soon Warning

**Scenario:**
- User ordering when restaurant closes in <30 minutes

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Closing in 25 minutes!             │
│                                         │
│  Please complete your order soon to     │
│  ensure we can fulfill it.              │
│                                         │
│  [Continue Ordering]  [Go to Checkout]  │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Show warning banner when <30 minutes to closing
- Update countdown in real-time
- Urgent color (yellow/orange)
- Block new orders when <5 minutes to closing

---

#### 3.2.3 Missing/Invalid Hours Data

**Scenario:**
- Backend returns null/invalid hours for a location

**Expected Behavior:**
```
Location Card:
📍 Gan Sipur Tel Aviv - Rothschild
   Rothschild Blvd 123, Tel Aviv
   ⚪ Hours unavailable
   📞 Call to confirm hours
   [Select Location]
```

**Technical Implementation:**
- Handle null hours gracefully
- Show "Hours unavailable" instead of crashing
- Provide phone number for user to call
- Log error for backend team
- Use cached hours if available

---

#### 3.2.4 Holiday/Special Hours

**Scenario:**
- Location has special hours for holiday

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  📍 Gan Sipur Tel Aviv - Rothschild    │
│                                         │
│  🎉 Special Hours - Passover           │
│  🔴 Closed Today                        │
│  🟢 Reopens April 24 at 11:00 AM       │
│                                         │
│  [View All Locations]                   │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Display special_hours reason prominently
- Show next opening date/time
- Allow browsing other locations
- Cache special hours client-side

---

### 3.3 Order History & Reorder Edge Cases

#### 3.3.1 All Items Discontinued

**Scenario:**
- User tries to reorder but all items no longer available

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Cannot Reorder                     │
├─────────────────────────────────────────┤
│                                         │
│  Sorry, none of the items from this     │
│  order are available anymore.           │
│                                         │
│  Items no longer available:             │
│  • Hummus Bowl                          │
│  • Falafel Plate                        │
│  • Classic Tahini                       │
│                                         │
│  [Browse Current Menu]                  │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Call validate-reorder API before adding to cart
- Show clear list of unavailable items
- Don't add anything to cart
- Suggest browsing current menu

---

#### 3.3.2 Some Items Discontinued

**Scenario:**
- User reorders but some items unavailable

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Some Items Unavailable             │
├─────────────────────────────────────────┤
│                                         │
│  2 of 4 items from your order are no    │
│  longer available:                      │
│                                         │
│  ❌ Hummus Bowl                         │
│  ❌ Classic Tahini                      │
│                                         │
│  Available items (₪48):                 │
│  ✓ Falafel Plate                        │
│  ✓ Soft Drink                           │
│                                         │
│  [Add Available Items]  [Cancel]        │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Show clear available vs unavailable split
- Display new total price
- User must confirm before adding to cart
- Suggest similar items if possible

---

#### 3.3.3 Price Increased Significantly

**Scenario:**
- Price increased >20% since last order

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Prices Have Changed                │
├─────────────────────────────────────────┤
│                                         │
│  Some items cost more than when you     │
│  last ordered:                          │
│                                         │
│  Hummus Bowl                            │
│  Was ₪25 → Now ₪28 (+₪3)               │
│                                         │
│  Original Total: ₪85                    │
│  New Total: ₪95 (+₪10)                 │
│                                         │
│  [Continue Anyway]  [Cancel]            │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Define threshold (20% or ₪10, whichever is less)
- Show old price vs new price
- Highlight total difference
- User must explicitly confirm
- Log significant price increases for analytics

---

#### 3.3.4 Order from Closed Location

**Scenario:**
- User tries to reorder from a permanently closed location

**Expected Behavior:**
```
Order Details Screen:
┌─────────────────────────────────────────┐
│  Order #GS-20240615-001                 │
│  June 15, 2024                          │
├─────────────────────────────────────────┤
│  📍 Gan Sipur Haifa - Port             │
│     ⚠️ This location is closed          │
│                                         │
│  Items:                                 │
│  • Hummus Bowl × 2                      │
│  • Falafel Plate × 1                    │
│                                         │
│  Total: ₪85                             │
│                                         │
│  [Order from Another Location]          │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Mark closed locations clearly
- Don't show "Reorder" button
- Offer to find similar location
- Keep order history visible (for records)

---

### 3.4 Payment Edge Cases

#### 3.4.1 Card Declined

**Scenario:**
- Payment gateway declines card

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ❌ Payment Declined                    │
├─────────────────────────────────────────┤
│                                         │
│  Your payment could not be processed.   │
│                                         │
│  Reason: Insufficient funds             │
│                                         │
│  Your order has not been placed.        │
│  Your cart has been saved.              │
│                                         │
│  Options:                               │
│  • Try a different payment method       │
│  • Update your card details             │
│  • Contact your bank                    │
│                                         │
│  [Try Another Card]  [Update Card]      │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Map gateway error codes to friendly messages
- Common reasons: insufficient funds, expired card, invalid CVV
- Keep cart intact (don't clear)
- Allow immediate retry
- Log failure for analytics

**Error Code Mapping:**
- `insufficient_funds` → "Insufficient funds. Please try another card."
- `card_declined` → "Card declined. Please contact your bank."
- `expired_card` → "Card has expired. Please update your card."
- `invalid_cvv` → "Incorrect CVV. Please check and try again."

---

#### 3.4.2 Network Timeout During Payment

**Scenario:**
- Network connection lost while processing payment

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⏳ Checking Payment Status...          │
├─────────────────────────────────────────┤
│                                         │
│  We lost connection while processing    │
│  your payment.                          │
│                                         │
│  Please wait while we verify if your    │
│  order went through...                  │
│                                         │
│  ⚠️ Do not close the app or retry      │
│                                         │
│  [Loading...]                           │
│                                         │
└─────────────────────────────────────────┘
```

Then:
```
┌─────────────────────────────────────────┐
│  ✅ Payment Successful!                 │
│  (or)                                   │
│  ⚠️ Payment Status Unknown              │
│                                         │
│  Please check your order history or     │
│  contact support:                       │
│  📞 +972-50-123-4567                   │
│                                         │
│  Order ID: #GS-20250115-001 (for ref)  │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Never assume payment failed
- Query backend for order status
- Retry status check 3 times (5s intervals)
- Prevent duplicate orders (idempotency key)
- If uncertain, show support contact
- Log for manual review

---

#### 3.4.3 Expired Card

**Scenario:**
- User tries to pay with expired card

**Expected Behavior:**
- Detect expiry before submission (client-side)
```
┌─────────────────────────────────────────┐
│  ⚠️  Card Expired                       │
├─────────────────────────────────────────┤
│                                         │
│  The card ending in 1234 expired        │
│  12/2024.                               │
│                                         │
│  [Update Card]  [Use Different Card]    │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Check expiry date client-side before API call
- Format: compare MM/YY with current date
- Offer to update card details
- Or switch to different saved card

---

#### 3.4.4 3D Secure Authentication

**Scenario:**
- Card requires 3D Secure verification

**Expected Behavior:**
1. Show "Verifying with your bank..." message
2. Open 3D Secure web view in-app
3. User completes verification
4. Return to app with result

```
┌─────────────────────────────────────────┐
│  🔒 Secure Verification                 │
├─────────────────────────────────────────┤
│                                         │
│  Your bank requires additional          │
│  verification for this payment.         │
│                                         │
│  [Web View with Bank's 3DS Page]        │
│                                         │
│                                         │
│                                         │
│                                         │
│  🔒 Secured by [Bank Name]             │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Use payment gateway's 3DS flow
- Open in WebView (not external browser)
- Handle return URL
- Process result (success/failure)
- Continue order flow

---

### 3.5 Network & Connectivity Edge Cases

#### 3.5.1 No Internet Connection

**Scenario:**
- User opens app with no internet

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  No Internet Connection             │
├─────────────────────────────────────────┤
│  You're offline                         │
│                                         │
│  You can:                               │
│  • Browse cached menu items             │
│  • View your saved order history        │
│  • Browse locations                     │
│                                         │
│  To place orders, please connect to     │
│  the internet.                          │
│                                         │
│  [Retry Connection]                     │
│                                         │
└─────────────────────────────────────────┘
```

**Persistent Banner:**
```
┌─────────────────────────────────────────┐
│  ⚠️ Offline - Some features unavailable │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Detect network state on launch and continuously
- Show banner at top when offline
- Allow browsing cached data (menu, history, locations)
- Disable order placement
- Queue actions for when connection restored
- Auto-refresh when connection returns

---

#### 3.5.2 Slow Connection

**Scenario:**
- User on slow 3G connection

**Expected Behavior:**
- Show loading states for >1 second
- Allow canceling slow requests
- Load low-res images first

```
Menu Screen:
┌─────────────────────────────────────────┐
│  Loading Menu...                        │
│  [Progress Bar]                         │
│                                         │
│  Taking longer than expected?           │
│  [Cancel] [Check Connection]            │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Set request timeout to 30 seconds
- Show loading indicator after 1 second
- Lazy load images (low-res placeholder first)
- Allow canceling long-running requests
- Cache aggressively

---

#### 3.5.3 API Server Down

**Scenario:**
- Backend API unavailable (500 errors)

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  🔧 Service Temporarily Unavailable     │
├─────────────────────────────────────────┤
│                                         │
│  We're experiencing technical issues.   │
│  Our team is working on it.             │
│                                         │
│  You can still:                         │
│  • Browse cached menu                   │
│  • View order history                   │
│  • Contact support                      │
│                                         │
│  📞 +972-50-123-4567                   │
│  💬 WhatsApp Support                    │
│                                         │
│  [Retry]  [Contact Support]             │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Detect 5xx errors
- Don't retry automatically (server likely down)
- Show maintenance message
- Provide support contact
- Allow manual retry
- Use cached data where possible

---

### 3.6 Multi-Location Edge Cases

#### 3.6.1 Switch Location with Cart Items

**Scenario:**
- User has items in cart, tries to switch location

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Clear Cart?                        │
├─────────────────────────────────────────┤
│                                         │
│  You have 3 items in your cart from     │
│  Gan Sipur Tel Aviv.                    │
│                                         │
│  Switching to Gan Sipur Jerusalem will  │
│  clear your cart.                       │
│                                         │
│  Current cart total: ₪95                │
│                                         │
│  [Cancel]  [Switch & Clear Cart]        │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Detect cart has items
- Block location switch with confirmation dialog
- User must explicitly confirm
- Save cart to history (allow recovery)
- Clear cart on confirmation
- Reload menu for new location

---

#### 3.6.2 Location Goes Inactive

**Scenario:**
- User's selected location becomes inactive while browsing

**Expected Behavior:**
```
┌─────────────────────────────────────────┐
│  ⚠️  Location Unavailable               │
├─────────────────────────────────────────┤
│                                         │
│  Gan Sipur Tel Aviv - Rothschild is     │
│  temporarily unavailable.               │
│                                         │
│  [Select Another Location]              │
│                                         │
└─────────────────────────────────────────┘
```

**Technical Implementation:**
- Poll location status periodically
- Detect status change
- Show alert immediately
- Redirect to location selector
- Don't clear cart (allow transfer if possible)

---

## 4. Offline Behavior

### 4.1 What Works Offline

✅ **Fully Functional:**
- View cached menu items
- Browse order history
- View saved addresses
- View saved payment methods (metadata only)
- View locations list
- Read restaurant hours (cached)

❌ **Requires Internet:**
- Place orders
- Add/remove items from cart (debatable - could queue)
- Update profile
- Add new payment method
- Real-time hours status
- Search menu

### 4.2 Offline Cache Strategy

**Cache Duration:**
- Menu: 30 minutes
- Locations: 1 hour
- Opening hours: 5 minutes
- Order history: Until updated
- User profile: Until updated

**Cache Size Limit:**
- Maximum 50 MB total
- Evict oldest data first

**Cache Update Strategy:**
- Background sync when app returns to foreground
- Manual refresh option available

---

## 5. Performance Scenarios

### 5.1 Slow App Launch

**Target:** Cold start <3 seconds

**If Slower:**
- Show animated splash screen (don't just freeze)
- Load critical data first (location, hours)
- Defer non-critical (order history)
- Use skeleton screens during load

### 5.2 Large Order History

**Scenario:**
- User with 100+ orders

**Expected Behavior:**
- Paginate (20 orders at a time)
- Lazy load images
- Virtual scrolling for performance
- Search/filter to find orders

### 5.3 Large Menu

**Scenario:**
- Location with 200+ menu items

**Expected Behavior:**
- Load by category
- Lazy load images
- Infinite scroll
- Search functionality

---

## 6. Accessibility Considerations

### 6.1 Visual Accessibility

**Large Text Support:**
- All text scales with Android font size settings
- Layouts adjust for larger text
- No clipping or overlap

**High Contrast:**
- Support Android high contrast mode
- Minimum 4.5:1 contrast ratio
- Clear focus indicators

**Color Blindness:**
- Don't rely on color alone
- Use icons + text for status (not just green/red)
- Example: "🟢 Open" not just "🟢"

### 6.2 Screen Reader Support

**TalkBack:**
- All interactive elements labeled
- Images have alt text
- Status announcements
- Navigation hierarchy clear

**Example Labels:**
- Button: "Add Hummus Bowl to cart, 28 shekels"
- Status: "Restaurant open until 10 PM"
- Navigation: "Navigate to home screen"

### 6.3 Motor Accessibility

**Touch Targets:**
- Minimum 48x48 dp
- Adequate spacing between buttons
- Swipe gestures have alternatives
- Support for external keyboard

---

## 7. Summary: Critical Edge Cases by Priority

### P0 - Must Handle in MVP

1. ✅ No internet connection
2. ✅ Location permission denied
3. ✅ Payment declined
4. ✅ Restaurant closed
5. ✅ Items unavailable on reorder
6. ✅ Switch location with items in cart
7. ✅ Network timeout during payment

### P1 - Handle in v1.1

1. ⚠️ GPS accuracy low
2. ⚠️ Price changed significantly
3. ⚠️ 3D Secure authentication
4. ⚠️ Closing soon warning
5. ⚠️ Special hours display

### P2 - Nice to Have

1. 📋 Order scheduling
2. 📋 Suggest similar items
3. 📋 Smart reorder (adjust quantities based on past behavior)

---

**Document End**

_This document covers major UX flows and edge cases. Additional scenarios will be discovered during development and testing._

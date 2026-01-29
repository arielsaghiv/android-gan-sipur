# API Requirements Document
# Android Gan Sipur App

**Version:** 1.0  
**Last Updated:** January 2025  
**Owner:** Product Manager & Developer Team

---

## Table of Contents

1. [Overview](#1-overview)
2. [API Architecture](#2-api-architecture)
3. [Endpoint Specifications](#3-endpoint-specifications)
4. [Data Models](#4-data-models)
5. [Authentication & Security](#5-authentication--security)
6. [Error Handling](#6-error-handling)
7. [Rate Limiting & Performance](#7-rate-limiting--performance)
8. [Testing Requirements](#8-testing-requirements)

---

## 1. Overview

### 1.1 Purpose

This document specifies all API requirements needed for the Android Gan Sipur mobile application. The backend API must provide data for restaurant locations, menus, opening hours, user authentication, order management, and payment processing.

### 1.2 Base URL

**Production:** `https://api.gansipur.com/v1`  
**Staging:** `https://api-staging.gansipur.com/v1`  
**Development:** `https://api-dev.gansipur.com/v1`

### 1.3 API Principles

- **RESTful design** - Use standard HTTP methods (GET, POST, PUT, DELETE)
- **JSON format** - All requests and responses in JSON
- **Versioning** - URL-based versioning (/v1/, /v2/)
- **Stateless** - Each request contains all necessary information
- **Secure** - HTTPS only, no plain HTTP

---

## 2. API Architecture

### 2.1 Request Format

**Headers:**
```
Content-Type: application/json
Accept: application/json
Authorization: Bearer {jwt_token}
X-App-Version: 1.0.0
X-Device-ID: {unique_device_id}
Accept-Language: he-IL (or en-US)
```

**Example Request:**
```http
GET /v1/locations HTTP/1.1
Host: api.gansipur.com
Content-Type: application/json
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
X-App-Version: 1.0.0
Accept-Language: he-IL
```

### 2.2 Response Format

**Success Response:**
```json
{
  "data": {
    /* Response data */
  },
  "meta": {
    "timestamp": "2025-01-15T12:30:00Z",
    "request_id": "req_123456"
  }
}
```

**Error Response:**
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {
      /* Additional error context */
    }
  },
  "meta": {
    "timestamp": "2025-01-15T12:30:00Z",
    "request_id": "req_123456"
  }
}
```

---

## 3. Endpoint Specifications

### 3.1 Locations

#### 3.1.1 Get All Locations

**Endpoint:** `GET /locations`

**Description:** Retrieves all active restaurant locations with basic information.

**Authentication:** Optional (shows public data, more details if authenticated)

**Query Parameters:**
- `status` (optional): Filter by status (active, inactive, all). Default: active
- `city` (optional): Filter by city name
- `latitude` (optional): User latitude for distance calculation
- `longitude` (optional): User longitude for distance calculation

**Response:**
```json
{
  "data": {
    "locations": [
      {
        "id": "loc_tlv_001",
        "name": "Gan Sipur Tel Aviv - Rothschild",
        "slug": "tel-aviv-rothschild",
        "address": {
          "street": "Rothschild Blvd 123",
          "city": "Tel Aviv",
          "state": "Tel Aviv District",
          "postal_code": "6688123",
          "country": "Israel",
          "country_code": "IL"
        },
        "coordinates": {
          "latitude": 32.0663,
          "longitude": 34.7746
        },
        "contact": {
          "phone": "+972-50-123-4567",
          "whatsapp": "+972-50-123-4567",
          "email": "tlv@gansipur.com"
        },
        "distance_km": 2.3,
        "is_open": true,
        "closes_at": "22:00",
        "supports_delivery": true,
        "supports_pickup": true,
        "status": "active",
        "created_at": "2024-01-01T00:00:00Z",
        "updated_at": "2025-01-10T15:30:00Z"
      }
    ]
  }
}
```

**Status Codes:**
- 200: Success
- 400: Invalid query parameters
- 500: Server error

---

#### 3.1.2 Get Location Details

**Endpoint:** `GET /locations/{location_id}`

**Description:** Retrieves detailed information for a specific location.

**Authentication:** Optional

**Path Parameters:**
- `location_id`: Unique location identifier

**Response:**
```json
{
  "data": {
    "id": "loc_tlv_001",
    "name": "Gan Sipur Tel Aviv - Rothschild",
    "description": "Our flagship location in the heart of Tel Aviv",
    "slug": "tel-aviv-rothschild",
    "address": { /* same as above */ },
    "coordinates": { /* same as above */ },
    "contact": { /* same as above */ },
    "hours": {
      "timezone": "Asia/Jerusalem",
      "regular_hours": {
        "sunday": { "open": "11:00", "close": "22:00", "is_closed": false },
        "monday": { "open": "11:00", "close": "22:00", "is_closed": false },
        "tuesday": { "open": "11:00", "close": "22:00", "is_closed": false },
        "wednesday": { "open": "11:00", "close": "22:00", "is_closed": false },
        "thursday": { "open": "11:00", "close": "23:00", "is_closed": false },
        "friday": { "open": "11:00", "close": "15:00", "is_closed": false },
        "saturday": { "is_closed": true }
      },
      "special_hours": [
        {
          "date": "2025-04-23",
          "reason": "Passover",
          "is_closed": true
        }
      ]
    },
    "current_status": {
      "is_open": true,
      "status": "open",
      "closes_at": "22:00",
      "opens_at": null,
      "next_open_day": null
    },
    "features": {
      "supports_delivery": true,
      "supports_pickup": true,
      "has_parking": true,
      "is_kosher": true
    },
    "images": [
      {
        "url": "https://cdn.gansipur.com/locations/tlv-001-main.jpg",
        "type": "exterior",
        "width": 1920,
        "height": 1080
      }
    ],
    "status": "active"
  }
}
```

**Status Codes:**
- 200: Success
- 404: Location not found
- 500: Server error

---

#### 3.1.3 Get Location Opening Hours

**Endpoint:** `GET /locations/{location_id}/hours`

**Description:** Retrieves detailed opening hours including special hours and holidays.

**Authentication:** Not required

**Response:**
```json
{
  "data": {
    "location_id": "loc_tlv_001",
    "timezone": "Asia/Jerusalem",
    "regular_hours": { /* same as above */ },
    "special_hours": [ /* same as above */ ],
    "current_status": {
      "is_open": true,
      "status": "open",
      "closes_at": "22:00",
      "closes_in_minutes": 45,
      "message": "Open until 10:00 PM"
    }
  }
}
```

---

### 3.2 Menu

#### 3.2.1 Get Location Menu

**Endpoint:** `GET /locations/{location_id}/menu`

**Description:** Retrieves full menu for a specific location.

**Authentication:** Not required

**Query Parameters:**
- `category_id` (optional): Filter by category
- `available_only` (optional): Show only available items. Default: true

**Response:**
```json
{
  "data": {
    "location_id": "loc_tlv_001",
    "menu": {
      "categories": [
        {
          "id": "cat_main",
          "name": "Main Dishes",
          "name_he": "מנות עיקריות",
          "description": "Our signature dishes",
          "display_order": 1,
          "icon_url": "https://cdn.gansipur.com/icons/main-dishes.svg"
        }
      ],
      "items": [
        {
          "id": "item_hummus_001",
          "name": "Classic Hummus Bowl",
          "name_he": "קערת חומוס קלאסית",
          "description": "Fresh hummus with tahini, olive oil, and chickpeas",
          "description_he": "חומוס טרי עם טחינה, שמן זית וחומוס",
          "category_id": "cat_main",
          "price": 28.00,
          "currency": "ILS",
          "image_url": "https://cdn.gansipur.com/items/hummus-bowl.jpg",
          "image_thumbnail_url": "https://cdn.gansipur.com/items/hummus-bowl-thumb.jpg",
          "is_available": true,
          "is_popular": true,
          "is_new": false,
          "is_vegetarian": true,
          "is_vegan": true,
          "is_gluten_free": false,
          "is_spicy": false,
          "calories": 350,
          "prep_time_minutes": 5,
          "options": [
            {
              "id": "opt_falafel",
              "name": "Add Falafel",
              "name_he": "הוספת פלאפל",
              "price": 5.00,
              "is_available": true
            }
          ],
          "allergens": ["sesame"],
          "display_order": 1
        }
      ]
    },
    "updated_at": "2025-01-15T08:00:00Z"
  }
}
```

**Status Codes:**
- 200: Success
- 404: Location not found
- 500: Server error

---

#### 3.2.2 Get Menu Item Details

**Endpoint:** `GET /items/{item_id}`

**Description:** Retrieves detailed information for a specific menu item.

**Authentication:** Not required

**Response:**
```json
{
  "data": {
    "id": "item_hummus_001",
    "name": "Classic Hummus Bowl",
    "name_he": "קערת חומוס קלאסית",
    "description": "Fresh hummus with tahini, olive oil, and chickpeas. Made fresh daily.",
    "description_he": "חומוס טרי עם טחינה, שמן זית וחומוס. מוכן טרי מדי יום.",
    "long_description": "Our signature hummus is made from premium chickpeas...",
    "category_id": "cat_main",
    "price": 28.00,
    "currency": "ILS",
    "images": [
      {
        "url": "https://cdn.gansipur.com/items/hummus-bowl-main.jpg",
        "width": 1920,
        "height": 1080,
        "type": "main"
      }
    ],
    "nutritional_info": {
      "calories": 350,
      "protein_g": 12,
      "carbs_g": 45,
      "fat_g": 15,
      "fiber_g": 8,
      "sodium_mg": 450
    },
    "dietary_tags": ["vegetarian", "vegan", "high-protein"],
    "allergens": ["sesame"],
    "ingredients": ["chickpeas", "tahini", "olive oil", "lemon juice", "garlic"],
    "is_available": true,
    "availability_locations": ["loc_tlv_001", "loc_jer_001"],
    "options": [ /* same as above */ ]
  }
}
```

---

### 3.3 Authentication

#### 3.3.1 Register User

**Endpoint:** `POST /auth/register`

**Description:** Creates a new user account.

**Authentication:** Not required

**Request Body:**
```json
{
  "name": "David Cohen",
  "email": "david@example.com",
  "phone": "+972501234567",
  "password": "SecurePass123!",
  "language": "he",
  "marketing_consent": true
}
```

**Response:**
```json
{
  "data": {
    "user": {
      "id": "user_123456",
      "name": "David Cohen",
      "email": "david@example.com",
      "phone": "+972501234567",
      "language": "he",
      "created_at": "2025-01-15T12:30:00Z"
    },
    "auth": {
      "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
      "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
      "token_type": "Bearer",
      "expires_in": 2592000
    }
  }
}
```

**Status Codes:**
- 201: User created successfully
- 400: Invalid input (email format, weak password, etc.)
- 409: Email or phone already exists
- 500: Server error

---

#### 3.3.2 Login

**Endpoint:** `POST /auth/login`

**Description:** Authenticates a user and returns access token.

**Authentication:** Not required

**Request Body:**
```json
{
  "identifier": "david@example.com",
  "password": "SecurePass123!",
  "device_id": "device_android_xyz"
}
```

**Response:**
```json
{
  "data": {
    "user": { /* same as register response */ },
    "auth": { /* same as register response */ }
  }
}
```

**Status Codes:**
- 200: Login successful
- 401: Invalid credentials
- 423: Account locked (too many failed attempts)
- 500: Server error

---

#### 3.3.3 Refresh Token

**Endpoint:** `POST /auth/refresh`

**Description:** Refreshes an expired access token.

**Authentication:** Required (refresh token)

**Request Body:**
```json
{
  "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response:**
```json
{
  "data": {
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "token_type": "Bearer",
    "expires_in": 2592000
  }
}
```

---

#### 3.3.4 Logout

**Endpoint:** `POST /auth/logout`

**Description:** Invalidates the current access token.

**Authentication:** Required

**Response:**
```json
{
  "data": {
    "message": "Logged out successfully"
  }
}
```

---

### 3.4 User Profile

#### 3.4.1 Get User Profile

**Endpoint:** `GET /users/me`

**Description:** Retrieves the authenticated user's profile.

**Authentication:** Required

**Response:**
```json
{
  "data": {
    "id": "user_123456",
    "name": "David Cohen",
    "email": "david@example.com",
    "phone": "+972501234567",
    "language": "he",
    "avatar_url": null,
    "addresses": [
      {
        "id": "addr_001",
        "label": "Home",
        "street": "Rothschild 123",
        "city": "Tel Aviv",
        "postal_code": "6688123",
        "floor": "3",
        "apartment": "12",
        "entrance": "A",
        "notes": "Green door on the left",
        "is_default": true
      }
    ],
    "preferences": {
      "notifications_enabled": true,
      "marketing_emails": false,
      "default_location_id": "loc_tlv_001"
    },
    "stats": {
      "total_orders": 24,
      "total_spent": 2450.00,
      "member_since": "2024-06-15T00:00:00Z"
    }
  }
}
```

---

#### 3.4.2 Update User Profile

**Endpoint:** `PUT /users/me`

**Description:** Updates the authenticated user's profile.

**Authentication:** Required

**Request Body:**
```json
{
  "name": "David Cohen",
  "phone": "+972501234567",
  "language": "en"
}
```

**Response:**
```json
{
  "data": {
    "user": { /* updated user object */ }
  }
}
```

---

### 3.5 Orders

#### 3.5.1 Get Order History

**Endpoint:** `GET /users/me/orders`

**Description:** Retrieves the user's order history.

**Authentication:** Required

**Query Parameters:**
- `page` (optional): Page number. Default: 1
- `per_page` (optional): Items per page. Default: 20, Max: 100
- `status` (optional): Filter by status (pending, confirmed, completed, cancelled)
- `from_date` (optional): Start date (ISO 8601)
- `to_date` (optional): End date (ISO 8601)

**Response:**
```json
{
  "data": {
    "orders": [
      {
        "id": "order_67890",
        "order_number": "GS-20250115-001",
        "location": {
          "id": "loc_tlv_001",
          "name": "Gan Sipur Tel Aviv - Rothschild"
        },
        "status": "completed",
        "status_history": [
          {
            "status": "pending",
            "timestamp": "2025-01-15T12:30:00Z"
          },
          {
            "status": "confirmed",
            "timestamp": "2025-01-15T12:31:00Z"
          },
          {
            "status": "completed",
            "timestamp": "2025-01-15T13:15:00Z"
          }
        ],
        "items": [
          {
            "id": "item_hummus_001",
            "name": "Classic Hummus Bowl",
            "name_he": "קערת חומוס קלאסית",
            "quantity": 2,
            "unit_price": 28.00,
            "total_price": 56.00,
            "options": [
              {
                "id": "opt_falafel",
                "name": "Add Falafel",
                "price": 5.00
              }
            ],
            "special_instructions": "Extra tahini please",
            "image_thumbnail_url": "https://cdn.gansipur.com/items/hummus-bowl-thumb.jpg"
          }
        ],
        "pricing": {
          "subtotal": 85.00,
          "delivery_fee": 10.00,
          "service_fee": 0.00,
          "discount": 0.00,
          "total": 95.00,
          "currency": "ILS"
        },
        "delivery_address": {
          "street": "Rothschild 123",
          "city": "Tel Aviv",
          "floor": "3",
          "apartment": "12"
        },
        "delivery_type": "delivery",
        "estimated_delivery_time": "2025-01-15T13:30:00Z",
        "actual_delivery_time": "2025-01-15T13:15:00Z",
        "payment_method": {
          "type": "credit_card",
          "last_four": "1234",
          "card_brand": "visa"
        },
        "special_instructions": "Please ring doorbell twice",
        "created_at": "2025-01-15T12:30:00Z",
        "updated_at": "2025-01-15T13:15:00Z"
      }
    ],
    "pagination": {
      "current_page": 1,
      "per_page": 20,
      "total_pages": 3,
      "total_items": 47
    }
  }
}
```

**Status Codes:**
- 200: Success
- 401: Unauthorized
- 500: Server error

---

#### 3.5.2 Get Order Details

**Endpoint:** `GET /orders/{order_id}`

**Description:** Retrieves detailed information for a specific order.

**Authentication:** Required (must be order owner)

**Response:**
```json
{
  "data": {
    /* Same structure as order in history, with additional details */
    "receipt_url": "https://cdn.gansipur.com/receipts/order_67890.pdf",
    "customer_support_contact": "+972501234567",
    "can_reorder": true,
    "can_cancel": false
  }
}
```

---

#### 3.5.3 Create Order

**Endpoint:** `POST /orders`

**Description:** Places a new order.

**Authentication:** Required

**Request Body:**
```json
{
  "location_id": "loc_tlv_001",
  "delivery_type": "delivery",
  "items": [
    {
      "item_id": "item_hummus_001",
      "quantity": 2,
      "options": ["opt_falafel"],
      "special_instructions": "Extra tahini please"
    }
  ],
  "delivery_address_id": "addr_001",
  "delivery_time": "asap",
  "payment_method_id": "pm_123456",
  "special_instructions": "Please ring doorbell twice",
  "apply_coupon": "FIRST10"
}
```

**Response:**
```json
{
  "data": {
    "order": { /* full order object */ },
    "payment_status": "successful",
    "estimated_delivery_time": "2025-01-15T13:30:00Z"
  }
}
```

**Status Codes:**
- 201: Order created successfully
- 400: Invalid input (unavailable items, closed location, etc.)
- 402: Payment failed
- 409: Duplicate order detected
- 500: Server error

---

#### 3.5.4 Validate Reorder

**Endpoint:** `POST /orders/{order_id}/validate-reorder`

**Description:** Validates if an old order can be reordered (checks item availability).

**Authentication:** Required

**Response:**
```json
{
  "data": {
    "can_reorder": true,
    "unavailable_items": [],
    "price_changes": [
      {
        "item_id": "item_hummus_001",
        "old_price": 25.00,
        "new_price": 28.00,
        "difference": 3.00
      }
    ],
    "estimated_total": 95.00,
    "warnings": [
      "Price of Classic Hummus Bowl has increased by ₪3.00"
    ]
  }
}
```

---

### 3.6 Payment

#### 3.6.1 Get Payment Methods

**Endpoint:** `GET /users/me/payment-methods`

**Description:** Retrieves user's saved payment methods.

**Authentication:** Required

**Response:**
```json
{
  "data": {
    "payment_methods": [
      {
        "id": "pm_123456",
        "type": "credit_card",
        "card_brand": "visa",
        "last_four": "1234",
        "expiry_month": 12,
        "expiry_year": 2026,
        "cardholder_name": "David Cohen",
        "is_default": true,
        "is_expired": false,
        "created_at": "2024-06-15T10:00:00Z"
      }
    ]
  }
}
```

---

#### 3.6.2 Add Payment Method

**Endpoint:** `POST /users/me/payment-methods`

**Description:** Adds a new payment method (tokenized).

**Authentication:** Required

**Request Body:**
```json
{
  "payment_token": "tok_1234567890",
  "is_default": true
}
```

**Note:** Card tokenization happens client-side via payment gateway SDK. Only token is sent to backend.

**Response:**
```json
{
  "data": {
    "payment_method": { /* payment method object */ }
  }
}
```

---

#### 3.6.3 Delete Payment Method

**Endpoint:** `DELETE /users/me/payment-methods/{payment_method_id}`

**Description:** Deletes a saved payment method.

**Authentication:** Required

**Response:**
```json
{
  "data": {
    "message": "Payment method deleted successfully"
  }
}
```

---

#### 3.6.4 Process Payment

**Endpoint:** `POST /payments/charge`

**Description:** Processes a payment for an order.

**Authentication:** Required

**Request Body:**
```json
{
  "order_id": "order_67890",
  "payment_method_id": "pm_123456",
  "cvv": "123",
  "amount": 95.00,
  "currency": "ILS"
}
```

**Response:**
```json
{
  "data": {
    "transaction_id": "txn_abc123",
    "status": "successful",
    "amount": 95.00,
    "currency": "ILS",
    "payment_method": {
      "type": "credit_card",
      "last_four": "1234"
    },
    "processed_at": "2025-01-15T12:30:00Z"
  }
}
```

**Status Codes:**
- 200: Payment successful
- 402: Payment declined
- 500: Server error

---

## 4. Data Models

### 4.1 Location Model

```typescript
interface Location {
  id: string;
  name: string;
  slug: string;
  description?: string;
  address: Address;
  coordinates: Coordinates;
  contact: ContactInfo;
  hours: OpeningHours;
  current_status: LocationStatus;
  features: LocationFeatures;
  images: Image[];
  status: 'active' | 'inactive' | 'temporarily_closed';
  created_at: string;
  updated_at: string;
}

interface Address {
  street: string;
  city: string;
  state?: string;
  postal_code: string;
  country: string;
  country_code: string;
}

interface Coordinates {
  latitude: number;
  longitude: number;
}

interface ContactInfo {
  phone: string;
  whatsapp?: string;
  email?: string;
}
```

### 4.2 Menu Item Model

```typescript
interface MenuItem {
  id: string;
  name: string;
  name_he: string;
  description: string;
  description_he: string;
  category_id: string;
  price: number;
  currency: string;
  image_url: string;
  image_thumbnail_url: string;
  is_available: boolean;
  is_popular: boolean;
  is_new: boolean;
  is_vegetarian: boolean;
  is_vegan: boolean;
  is_gluten_free: boolean;
  is_spicy: boolean;
  calories?: number;
  prep_time_minutes?: number;
  options: ItemOption[];
  allergens: string[];
  display_order: number;
}

interface ItemOption {
  id: string;
  name: string;
  name_he: string;
  price: number;
  is_available: boolean;
}
```

### 4.3 Order Model

```typescript
interface Order {
  id: string;
  order_number: string;
  location: {
    id: string;
    name: string;
  };
  status: 'pending' | 'confirmed' | 'preparing' | 'ready' | 'completed' | 'cancelled';
  status_history: StatusHistory[];
  items: OrderItem[];
  pricing: OrderPricing;
  delivery_address?: DeliveryAddress;
  delivery_type: 'delivery' | 'pickup';
  estimated_delivery_time?: string;
  actual_delivery_time?: string;
  payment_method: PaymentMethod;
  special_instructions?: string;
  created_at: string;
  updated_at: string;
}
```

---

## 5. Authentication & Security

### 5.1 JWT Authentication

**Token Structure:**
```json
{
  "header": {
    "alg": "HS256",
    "typ": "JWT"
  },
  "payload": {
    "sub": "user_123456",
    "email": "david@example.com",
    "iat": 1705319400,
    "exp": 1707911400,
    "roles": ["customer"]
  }
}
```

**Token Expiration:**
- Access token: 30 days
- Refresh token: 90 days

**Token Storage:**
- Client stores tokens securely (Android EncryptedSharedPreferences)
- Server maintains token blacklist for logged-out users

### 5.2 Security Headers

All API responses should include:
```
X-Content-Type-Options: nosniff
X-Frame-Options: DENY
X-XSS-Protection: 1; mode=block
Strict-Transport-Security: max-age=31536000; includeSubDomains
Content-Security-Policy: default-src 'self'
```

### 5.3 Rate Limiting

- **Anonymous requests:** 50/minute per IP
- **Authenticated requests:** 200/minute per user
- **Order placement:** 5/minute per user

**Rate Limit Headers:**
```
X-RateLimit-Limit: 200
X-RateLimit-Remaining: 187
X-RateLimit-Reset: 1705320000
```

---

## 6. Error Handling

### 6.1 Error Codes

| Code | Description | HTTP Status |
|------|-------------|-------------|
| `INVALID_REQUEST` | Request validation failed | 400 |
| `UNAUTHORIZED` | Authentication required | 401 |
| `FORBIDDEN` | Insufficient permissions | 403 |
| `NOT_FOUND` | Resource not found | 404 |
| `CONFLICT` | Resource conflict (duplicate) | 409 |
| `VALIDATION_ERROR` | Input validation failed | 422 |
| `RATE_LIMIT_EXCEEDED` | Too many requests | 429 |
| `SERVER_ERROR` | Internal server error | 500 |
| `SERVICE_UNAVAILABLE` | Service temporarily unavailable | 503 |

### 6.2 Validation Errors

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Request validation failed",
    "details": {
      "fields": {
        "email": ["Email format is invalid"],
        "password": ["Password must be at least 8 characters"]
      }
    }
  }
}
```

---

## 7. Rate Limiting & Performance

### 7.1 Caching

**Client-Side Caching:**
- Locations: Cache for 1 hour
- Menu: Cache for 30 minutes
- Opening hours: Cache for 5 minutes
- User profile: Cache until update

**Server-Side Caching:**
- CDN caching for images
- Redis caching for frequently accessed data

### 7.2 Performance Requirements

- **Response time:** < 500ms for 95% of requests
- **Throughput:** Support 1000 requests/second
- **Uptime:** 99.9% availability

---

## 8. Testing Requirements

### 8.1 Test Data

Backend must provide test/staging environment with:
- Sample locations (at least 5)
- Complete menu with 50+ items
- Test user accounts
- Order history with various statuses
- Test payment methods (sandbox mode)

### 8.2 Testing Endpoints

**Health Check:**
```
GET /health
Response: { "status": "ok", "timestamp": "2025-01-15T12:30:00Z" }
```

**Version Info:**
```
GET /version
Response: { "version": "1.0.0", "build": "2025011501" }
```

---

## Appendix: Change Log

| Version | Date | Changes |
|---------|------|---------|
| 1.0 | 2025-01-15 | Initial API requirements document |

---

**Document End**

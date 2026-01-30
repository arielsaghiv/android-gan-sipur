# Gan Sipur API Integration Guide

## How to Capture the Order Submission POST Request

### Step 1: Open Browser Developer Tools
1. Open Google Chrome or Firefox
2. Navigate to: https://gansipur.foodbox.co.il/shop/
3. Press `F12` to open Developer Tools
4. Click on the **Network** tab
5. Check "Preserve log" option (to keep requests after page navigation)

### Step 2: Make a Test Order
1. Add some items to your cart on the website
2. Go to checkout
3. Fill in the form with test data:
   - Name: Test User
   - Phone: 0501234567
   - Address: Test Street 1
   - Credit card: 000000 (or any test number they accept)
4. **Before submitting**, make sure the Network tab is still recording
5. Submit the order

### Step 3: Find the POST Request
1. In the Network tab, look for requests with Method: **POST**
2. Look for URLs containing words like:
   - `/order`
   - `/checkout`
   - `/submit`
   - `/cart/complete`
   - `/api/`
3. Click on the POST request

### Step 4: Extract Information
For the POST request you find, document:

#### Request Headers:
```
POST https://gansipur.foodbox.co.il/api/XXXXX
Content-Type: application/json
Authorization: Bearer XXXXX (if present)
X-API-Key: XXXXX (if present)
```

#### Request Payload (Body):
```json
{
  "customer": {
    "name": "...",
    "phone": "...",
    "address": "..."
  },
  "items": [
    {
      "id": "...",
      "quantity": 1,
      "price": 25.00
    }
  ],
  "payment": {
    "method": "credit_card",
    "card_number": "..."
  },
  "total": 35.00
}
```

#### Response:
```json
{
  "success": true,
  "order_id": "12345",
  "message": "Order received"
}
```

### Step 5: Share the Information
Copy and paste:
1. **Full URL** of the POST request
2. **Request Headers** (all of them)
3. **Request Payload** (the JSON body)
4. **Response** (what the server returns)

## Example Screenshot Locations

1. **Network Tab**: `Developer Tools > Network`
2. **Request Details**: Click on POST request, then:
   - **Headers** tab: Shows URL and headers
   - **Payload** tab: Shows the JSON body sent
   - **Response** tab: Shows what server returned

## Alternative: Use cURL

The Network tab has an option to "Copy as cURL". Right-click on the POST request and select:
- Chrome: "Copy > Copy as cURL"
- Firefox: "Copy > Copy as cURL"

This will give you a complete command that shows everything.

## What We Need

Once you provide this information, I can:
1. Update `lib/services/order_service.dart` with the correct API endpoint
2. Match the request format to what Gan Sipur expects
3. Handle authentication if required
4. Process the response correctly

## Current Implementation Status

✅ **Completed:**
- Checkout screen UI with all form fields
- Credit card validation and formatting
- Customer information collection
- Order model and data structure
- Order service skeleton

⏳ **Waiting for API details to complete:**
- Exact API endpoint URL
- Request format (field names, structure)
- Authentication method (if any)
- Response handling

## Test the UI Now

You can test the checkout screen UI right now:
1. Run: `./run-linux.sh` (for quick testing)
2. Add items to cart
3. Go to checkout
4. Fill in the form (use any test data)
5. Click "Submit Order"

Currently it will show an error because we don't have the real API endpoint yet, but you can verify the UI works correctly!

## Payment Test Cards

Common test credit card numbers (you can try these on the website):
- `4580000000000000` (Israeli Visa)
- `5326000000000000` (Israeli Mastercard)  
- `000000` (if they have a simple test mode)

## Questions to Ask Restaurant

If you contact Gan Sipur directly, ask:
1. Do they have a public API for orders?
2. How do they want to receive orders from third-party apps?
3. Do they have API documentation?
4. Is there a test environment or sandbox?
5. What authentication method do they use?

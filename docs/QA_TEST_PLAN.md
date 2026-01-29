# QA Test Plan - Gan Sipur Application

## Overview

This document outlines the comprehensive testing strategy for the Gan Sipur mobile application, a food ordering platform built with Flutter.

## Test Strategy

### Testing Levels

1. **Unit Testing**: Test individual components and business logic in isolation
2. **Widget Testing**: Test UI components and their interactions
3. **Integration Testing**: Test complete user flows end-to-end
4. **Manual Testing**: Exploratory testing and user acceptance testing

## Test Coverage

### 1. Unit Tests

#### 1.1 Model Tests

**MenuItem Model** (`test/unit/models/menu_item_test.dart`)
- ✅ Model creation with required fields
- ✅ Model creation with all optional fields
- ✅ JSON serialization (toJson)
- ✅ JSON deserialization (fromJson)
- ✅ Handling missing optional fields
- ✅ Price type conversion (int to double)
- ✅ copyWith functionality
- ✅ Maintaining original values

**CartItem Model** (`test/unit/models/cart_item_test.dart`)
- ✅ Model creation with default quantity
- ✅ Model creation with custom quantity
- ✅ Special instructions handling
- ✅ Total price calculation
- ✅ Dynamic quantity updates
- ✅ JSON serialization/deserialization
- ✅ copyWith functionality
- ✅ Edge cases (zero price)

#### 1.2 Provider Tests

**CartProvider** (`test/unit/providers/cart_provider_test.dart`)
- ✅ Empty cart initialization
- ✅ Adding items to cart
- ✅ Adding multiple items
- ✅ Incrementing quantity for existing items
- ✅ Custom quantity and special instructions
- ✅ Removing items
- ✅ Updating quantity
- ✅ Incrementing/decrementing quantity
- ✅ Auto-removal when quantity reaches zero
- ✅ Total item count calculation
- ✅ Total price calculation
- ✅ Clearing all items
- ✅ Getting item by ID
- ✅ Getting quantity by ID
- ✅ Immutable items list
- ✅ Complex operation sequences

**MenuProvider** (`test/unit/providers/menu_provider_test.dart`)
- ✅ Menu loading and initialization
- ✅ Default category selection
- ✅ Category filtering
- ✅ Getting item by ID
- ✅ Getting items by category
- ✅ Category list management
- ✅ Refresh functionality
- ✅ Multiple category switches
- ✅ Menu item validation
- ✅ Filter correctness

### 2. Widget Tests

**CustomButton** (`test/widgets/custom_button_test.dart`)
- ✅ Button rendering with text
- ✅ Elevated button (default)
- ✅ Outlined button variant
- ✅ Click handler (onPressed)
- ✅ Disabled state
- ✅ Loading state
- ✅ Icon display
- ✅ Custom width/height
- ✅ Default dimensions
- ✅ Multiple state combinations

**CartScreen** (`test/widgets/cart_screen_test.dart`)
- ✅ Empty cart display
- ✅ Continue shopping button
- ✅ Cart items display
- ✅ Multiple items display
- ✅ Quantity display
- ✅ Increment/decrement quantity
- ✅ Item removal (quantity to zero)
- ✅ Item removal (close button)
- ✅ Subtotal calculation
- ✅ Delivery fee display
- ✅ Total calculation
- ✅ Checkout button
- ✅ Checkout snackbar
- ✅ Clear cart button
- ✅ Clear cart functionality
- ✅ Dynamic total updates

**MenuScreen** (`test/widgets/menu_screen_test.dart`)
- ✅ Loading indicator
- ✅ Menu items grid
- ✅ Category filter display
- ✅ All categories visible
- ✅ Category selection
- ✅ Menu item cards
- ✅ Item names display
- ✅ Item prices display
- ✅ Add to cart functionality
- ✅ Add to cart snackbar
- ✅ Search icon
- ✅ Filter icon
- ✅ Add icon on items
- ✅ "הכל" category (all items)
- ✅ Category filtering
- ✅ Empty category message
- ✅ Multiple category switches
- ✅ Multiple cart additions
- ✅ App bar title

### 3. Integration Tests

**End-to-End Flows** (`integration_test/app_test.dart`)

**Test 1: Complete User Flow**
- ✅ App launch verification
- ✅ Home screen display
- ✅ Navigate to menu
- ✅ Menu items load
- ✅ Add item to cart
- ✅ Add confirmation snackbar
- ✅ Add multiple items
- ✅ Navigate to cart
- ✅ Cart items display
- ✅ Subtotal, delivery, total display
- ✅ Price formatting
- ✅ Quantity increment
- ✅ Quantity decrement
- ✅ Checkout action
- ✅ Navigate to home
- ✅ Navigate to profile

**Test 2: Cart Operations**
- ✅ Navigate to menu
- ✅ Add item to cart
- ✅ View cart
- ✅ Remove item from cart
- ✅ Verify empty cart

**Test 3: Category Filtering**
- ✅ Display categories
- ✅ Select category
- ✅ Verify filtered items
- ✅ Return to all items

**Test 4: Multiple Items and Calculations**
- ✅ Add multiple items
- ✅ Verify cart calculations
- ✅ Verify delivery fee (₪10.00)
- ✅ Clear entire cart

**Test 5: Navigation**
- ✅ Navigate through all screens
- ✅ Verify bottom navigation bar

## Test Data

### Test Menu Items

Menu items are loaded from `MockData.getMenuItems()` with various categories:
- Main dishes (מנות עיקריות)
- Appetizers (מנות פתיחה)
- Desserts (קינוחים)
- Beverages (משקאות)

### Test Scenarios

#### Positive Scenarios
- Valid item addition
- Successful cart operations
- Correct price calculations
- Smooth navigation

#### Negative Scenarios
- Empty cart handling
- Removing non-existent items
- Invalid quantity updates (negative, zero)

#### Edge Cases
- Single item in cart
- Maximum quantity
- Zero-price items
- Empty categories

## Test Environment

### Requirements
- Flutter SDK 3.10.7 or higher
- Dart SDK 3.10.7 or higher
- Android/iOS emulator or physical device
- Integration test device requirements:
  - Minimum API level 21 (Android 5.0)
  - iOS 12.0+

### Dependencies
- `flutter_test`: Built-in testing framework
- `integration_test`: Flutter integration testing
- `provider`: State management (test support)

## Test Execution

### Automated Testing

```bash
# Run all unit and widget tests
flutter test

# Run with coverage
flutter test --coverage

# Run specific test file
flutter test test/unit/models/menu_item_test.dart

# Run integration tests
flutter test integration_test/app_test.dart
```

### Manual Testing

#### Checklist
- [ ] App launches without crashes
- [ ] All screens load correctly
- [ ] Images load properly (when implemented)
- [ ] Animations are smooth
- [ ] Gestures work correctly
- [ ] Back button navigation
- [ ] App bar actions
- [ ] Bottom navigation
- [ ] Snackbar messages
- [ ] Error handling
- [ ] Loading states
- [ ] Empty states

#### Device Testing Matrix
- [ ] Android phone
- [ ] Android tablet
- [ ] iOS phone (iPhone)
- [ ] iOS tablet (iPad)
- [ ] Different screen sizes
- [ ] Different OS versions

## Test Metrics

### Current Coverage
- **Unit Tests**: 100+ test cases
- **Widget Tests**: 60+ test cases
- **Integration Tests**: 5 comprehensive flows

### Success Criteria
- All unit tests pass
- All widget tests pass
- All integration tests pass
- No critical bugs
- Performance within acceptable limits

## Known Issues and Limitations

### Current Limitations
1. Mock data is used instead of real API
2. Image loading not implemented
3. Checkout flow is placeholder
4. Search functionality not implemented
5. Filter functionality not implemented

### Future Test Coverage
- [ ] API integration tests
- [ ] Image caching tests
- [ ] Offline mode tests
- [ ] Search functionality tests
- [ ] Filter functionality tests
- [ ] Payment integration tests
- [ ] User authentication tests
- [ ] Order history tests
- [ ] Performance tests
- [ ] Accessibility tests

## Bug Tracking

### Severity Levels
- **Critical**: App crash, data loss
- **High**: Major feature broken
- **Medium**: Minor feature issue
- **Low**: Cosmetic issue

### Reporting Process
1. Create issue in GitHub
2. Add appropriate labels
3. Assign to developer
4. Link related PRs
5. Verify fix in next release

## Continuous Integration

### CI/CD Pipeline
- Run tests on every commit
- Run tests on pull requests
- Generate coverage reports
- Deploy after all tests pass

### Test Automation
- Unit tests: Run on every commit
- Widget tests: Run on every commit
- Integration tests: Run on pull requests
- Manual tests: Run before release

## Test Maintenance

### Regular Updates
- Update tests when features change
- Add tests for new features
- Refactor tests for clarity
- Remove obsolete tests

### Review Schedule
- Weekly: Review failing tests
- Monthly: Review test coverage
- Quarterly: Review test strategy
- Annually: Review test infrastructure

## Conclusion

This test plan ensures comprehensive coverage of the Gan Sipur application across all testing levels. The combination of unit, widget, and integration tests provides confidence in the application's functionality, while the manual testing checklist ensures a good user experience.

## References

- [Flutter Testing Documentation](https://flutter.dev/docs/testing)
- [Widget Testing Best Practices](https://flutter.dev/docs/cookbook/testing/widget/introduction)
- [Integration Testing Guide](https://flutter.dev/docs/testing/integration-tests)
- [Provider Package Testing](https://pub.dev/packages/provider#testing)

---

**Last Updated**: January 2025  
**Document Version**: 1.0  
**Author**: QA Automation Team

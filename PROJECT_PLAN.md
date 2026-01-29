# Android Gan Sipur - Project Plan

## Project Overview

**Objective**: Create a Flutter mobile application for Android that interfaces with the Gan Sipur food ordering website (https://gansipur.foodbox.co.il/shop/).

**Target**: Google Play Store release, compatible with all modern Android devices.

## Phase 1: Setup & Foundation (Week 1)

**Status**: In Progress  
**Owner**: @developer  
**Total Estimated Effort**: 12-16 hours

### 1.1 Environment Setup
**Status**: ✅ Completed  
**Effort**: 4 hours  
**Dependencies**: None  
**Owner**: @developer

#### Sub-tasks:
- [x] **1.1.1** Install Flutter SDK (1h)
  - Download and install Flutter SDK
  - Add Flutter to system PATH
  - Run `flutter doctor` to verify installation
  - **Acceptance Criteria**: `flutter doctor` shows no critical issues
  
- [x] **1.1.2** Initialize Flutter project (1h)
  - Create new Flutter project: `flutter create android_gan_sipur`
  - Verify project structure
  - Run initial app on emulator/device
  - **Acceptance Criteria**: Default Flutter app runs successfully

- [x] **1.1.3** Set up version control (1h)
  - Initialize Git repository
  - Create .gitignore for Flutter
  - Create initial commit
  - Set up remote repository (GitHub/GitLab)
  - **Acceptance Criteria**: Code is tracked in Git with proper .gitignore

- [x] **1.1.4** Set up development environment (1h)
  - Install Android Studio / VS Code with Flutter extensions
  - Configure emulator or connect physical device
  - Set up debugging tools
  - Install recommended Flutter plugins
  - **Acceptance Criteria**: Can run and debug app from IDE

### 1.2 Project Configuration
**Status**: 🔄 In Progress  
**Effort**: 4 hours  
**Dependencies**: 1.1  
**Owner**: @developer

#### Sub-tasks:
- [ ] **1.2.1** Configure Android build settings (2h)
  - Update `android/app/build.gradle` with proper minSdkVersion (23+)
  - Set targetSdkVersion to latest stable (34)
  - Configure app ID: `com.gansipur.app`
  - Set initial version: 1.0.0+1
  - Configure ProGuard rules (if needed)
  - **Acceptance Criteria**: App builds successfully with correct configuration
  - **Files to modify**: 
    - `android/app/build.gradle`
    - `android/app/src/main/AndroidManifest.xml`

- [ ] **1.2.2** Update app metadata (1h)
  - Change app name in `AndroidManifest.xml`
  - Update app display name to "Gan Sipur"
  - Set initial app icon (placeholder)
  - Configure app permissions (Internet, Network State)
  - **Acceptance Criteria**: App displays correct name and requests necessary permissions
  - **Files to modify**:
    - `android/app/src/main/AndroidManifest.xml`
    - `pubspec.yaml` (name and description)

- [ ] **1.2.3** Configure project dependencies (1h)
  - Add initial dependencies to `pubspec.yaml`
  - Run `flutter pub get`
  - Verify all packages resolve correctly
  - Document dependency choices in README
  - **Acceptance Criteria**: All dependencies install without conflicts
  - **Packages to add**:
    ```yaml
    http: ^1.1.0
    provider: ^6.1.1
    shared_preferences: ^2.2.2
    cached_network_image: ^3.3.1
    intl: ^0.19.0
    ```

### 1.3 Architecture Foundation
**Status**: ⏳ Pending  
**Effort**: 4-6 hours  
**Dependencies**: 1.2  
**Owner**: @developer

#### Sub-tasks:
- [ ] **1.3.1** Create project folder structure (1h)
  - Create folder structure in `lib/`:
    ```
    lib/
    ├── models/
    ├── services/
    ├── screens/
    ├── widgets/
    ├── utils/
    └── constants/
    ```
  - Add README.md in each folder explaining its purpose
  - **Acceptance Criteria**: All folders exist with documentation
  - **Owner**: @developer

- [ ] **1.3.2** Set up app theme and constants (2h)
  - Create `lib/constants/app_theme.dart`
  - Define color scheme matching Gan Sipur branding
  - Set up typography (text styles)
  - Create `lib/constants/app_constants.dart` for API URLs, etc.
  - **Acceptance Criteria**: Theme is defined and can be applied to MaterialApp
  - **Files to create**:
    - `lib/constants/app_theme.dart`
    - `lib/constants/app_constants.dart`
    - `lib/constants/app_strings.dart`
  - **Owner**: @developer

- [ ] **1.3.3** Implement basic navigation structure (2h)
  - Set up basic routing (named routes or go_router)
  - Create placeholder screens (Home, Menu, Cart, Profile)
  - Implement bottom navigation bar
  - Test navigation between screens
  - **Acceptance Criteria**: Can navigate between all main screens
  - **Files to create**:
    - `lib/routes/app_routes.dart`
    - `lib/screens/home_screen.dart`
    - `lib/screens/menu_screen.dart`
    - `lib/screens/cart_screen.dart`
    - `lib/screens/profile_screen.dart`
  - **Owner**: @developer

- [ ] **1.3.4** Create base widgets (1h)
  - Create custom button widget
  - Create loading indicator widget
  - Create error display widget
  - Add to `lib/widgets/common/`
  - **Acceptance Criteria**: Reusable widgets are available and documented
  - **Files to create**:
    - `lib/widgets/common/custom_button.dart`
    - `lib/widgets/common/loading_indicator.dart`
    - `lib/widgets/common/error_widget.dart`
  - **Owner**: @developer

### 1.4 Documentation & Review
**Status**: ⏳ Pending  
**Effort**: 2 hours  
**Dependencies**: 1.3  
**Owner**: @project-manager, @developer

#### Sub-tasks:
- [ ] **1.4.1** Create development documentation (1h)
  - Document setup instructions in SETUP.md
  - Add architecture overview to README.md
  - Create CONTRIBUTING.md guidelines
  - **Acceptance Criteria**: New developers can set up project from docs
  - **Owner**: @developer

- [ ] **1.4.2** Phase 1 review and sign-off (1h)
  - Code review of all Phase 1 changes
  - Verify all acceptance criteria met
  - Test app on physical device
  - Document any issues or tech debt
  - **Acceptance Criteria**: @qa-checker approves Phase 1 completion
  - **Owner**: @qa-checker, @project-manager

---

## Phase 2: API Integration & Data Layer (Week 2)

**Status**: ⏳ Pending  
**Owner**: @developer, @product-manager  
**Total Estimated Effort**: 20-24 hours

### 2.1 API Analysis & Documentation
**Status**: ⏳ Pending  
**Effort**: 6 hours  
**Dependencies**: Phase 1 complete  
**Owner**: @developer, @product-manager

#### Sub-tasks:
- [ ] **2.1.1** Analyze Gan Sipur website (3h)
  - Visit https://gansipur.foodbox.co.il/shop/
  - Inspect network requests using browser DevTools
  - Document all API endpoints (GET/POST/PUT/DELETE)
  - Identify authentication mechanism
  - Document request/response formats
  - **Acceptance Criteria**: Complete API documentation with examples
  - **Deliverable**: `docs/API_DOCUMENTATION.md`
  - **Owner**: @developer

- [ ] **2.1.2** Test API endpoints (2h)
  - Use Postman/Insomnia to test each endpoint
  - Verify response schemas
  - Test error scenarios (404, 401, 500, etc.)
  - Document rate limits or restrictions
  - **Acceptance Criteria**: All endpoints tested and documented
  - **Owner**: @developer

- [ ] **2.1.3** Create API integration plan (1h)
  - Prioritize endpoints by importance
  - Identify required vs. optional endpoints
  - Plan authentication flow
  - Document any blockers or risks
  - **Acceptance Criteria**: Clear plan for implementation
  - **Owner**: @project-manager, @developer

### 2.2 Data Models & Schema
**Status**: ⏳ Pending  
**Effort**: 5 hours  
**Dependencies**: 2.1  
**Owner**: @developer

#### Sub-tasks:
- [ ] **2.2.1** Design core data models (3h)
  - Create `MenuItem` model (id, name, description, price, image, category)
  - Create `Category` model (id, name, icon)
  - Create `Cart` model with items list
  - Create `CartItem` model (menuItem, quantity, options)
  - Create `Order` model (id, items, total, status, timestamp)
  - Create `User` model (id, name, email, phone, addresses)
  - Create `Address` model (street, city, zipcode, default)
  - Add JSON serialization (toJson/fromJson)
  - **Acceptance Criteria**: All models have proper typing and serialization
  - **Files to create**:
    - `lib/models/menu_item.dart`
    - `lib/models/category.dart`
    - `lib/models/cart.dart`
    - `lib/models/cart_item.dart`
    - `lib/models/order.dart`
    - `lib/models/user.dart`
    - `lib/models/address.dart`
  - **Owner**: @developer

- [ ] **2.2.2** Create model unit tests (2h)
  - Write tests for JSON serialization/deserialization
  - Test edge cases (null values, empty strings)
  - Verify model validation logic
  - **Acceptance Criteria**: 100% test coverage for models
  - **Files to create**:
    - `test/models/menu_item_test.dart`
    - `test/models/cart_test.dart`
    - `test/models/order_test.dart`
    - `test/models/user_test.dart`
  - **Owner**: @developer, @qa-checker

### 2.3 HTTP Client & API Service
**Status**: ⏳ Pending  
**Effort**: 6 hours  
**Dependencies**: 2.2  
**Owner**: @developer

#### Sub-tasks:
- [ ] **2.3.1** Implement HTTP client service (2h)
  - Create `lib/services/http_client.dart`
  - Configure base URL and headers
  - Implement request/response interceptors
  - Add logging for debugging
  - Handle network connectivity checks
  - **Acceptance Criteria**: Reusable HTTP client with proper configuration
  - **Owner**: @developer

- [ ] **2.3.2** Create API service layer (3h)
  - Create `lib/services/api_service.dart`
  - Implement methods:
    - `fetchMenu()` - Get all menu items
    - `fetchCategories()` - Get categories
    - `login(email, password)` - User authentication
    - `register(userData)` - User registration
    - `placeOrder(orderData)` - Submit order
    - `fetchOrders()` - Get user order history
  - Map API responses to data models
  - **Acceptance Criteria**: All API methods return typed models
  - **Files to create**:
    - `lib/services/api_service.dart`
  - **Owner**: @developer

- [ ] **2.3.3** Implement error handling (1h)
  - Create custom exception classes
  - Handle network errors (timeout, no connection)
  - Handle HTTP errors (400, 401, 404, 500)
  - Create user-friendly error messages
  - **Acceptance Criteria**: All error scenarios handled gracefully
  - **Files to create**:
    - `lib/utils/exceptions.dart`
    - `lib/utils/error_handler.dart`
  - **Owner**: @developer

### 2.4 State Management Setup
**Status**: ⏳ Pending  
**Effort**: 4 hours  
**Dependencies**: 2.3  
**Owner**: @developer

#### Sub-tasks:
- [ ] **2.4.1** Choose state management solution (1h)
  - Evaluate Provider vs. Riverpod vs. Bloc
  - Document decision rationale
  - Get approval from @product-manager
  - **Acceptance Criteria**: State management solution chosen and documented
  - **Owner**: @developer, @project-manager

- [ ] **2.4.2** Implement providers/state classes (2h)
  - Create `MenuProvider` for menu items
  - Create `CartProvider` for shopping cart
  - Create `UserProvider` for user data
  - Create `OrderProvider` for orders
  - Implement state update methods
  - **Acceptance Criteria**: All providers properly manage state
  - **Files to create**:
    - `lib/providers/menu_provider.dart`
    - `lib/providers/cart_provider.dart`
    - `lib/providers/user_provider.dart`
    - `lib/providers/order_provider.dart`
  - **Owner**: @developer

- [ ] **2.4.3** Integrate providers with app (1h)
  - Wrap app with MultiProvider/ProviderScope
  - Connect providers to API services
  - Test state updates flow
  - **Acceptance Criteria**: Providers accessible throughout app
  - **Owner**: @developer

### 2.5 Mock Data & Testing
**Status**: ⏳ Pending  
**Effort**: 3-4 hours  
**Dependencies**: 2.4  
**Owner**: @developer

#### Sub-tasks:
- [ ] **2.5.1** Create mock data (2h)
  - Generate mock menu items (20+ items)
  - Create sample categories
  - Generate sample user data
  - Create mock order history
  - **Acceptance Criteria**: Comprehensive mock data for development
  - **Files to create**:
    - `lib/utils/mock_data.dart`
  - **Owner**: @developer

- [ ] **2.5.2** Implement mock mode toggle (1h)
  - Add environment flag for mock mode
  - Create mock API service implementation
  - Allow switching between mock and real API
  - **Acceptance Criteria**: Can develop UI without real API
  - **Owner**: @developer

- [ ] **2.5.3** Integration testing (1-2h)
  - Test API service with mock data
  - Test state management flow
  - Verify data flows from API → Provider → UI
  - **Acceptance Criteria**: @qa-checker confirms data layer works
  - **Owner**: @qa-checker, @developer

### 2.6 Phase 2 Review
**Status**: ⏳ Pending  
**Effort**: 2 hours  
**Dependencies**: 2.5  
**Owner**: @project-manager, @qa-checker

#### Sub-tasks:
- [ ] **2.6.1** Code review (1h)
  - Review all data layer code
  - Check error handling coverage
  - Verify test coverage
  - Check documentation completeness
  - **Acceptance Criteria**: Code meets quality standards
  - **Owner**: @project-manager

- [ ] **2.6.2** Phase 2 sign-off (1h)
  - Verify all acceptance criteria met
  - Test with both mock and real API
  - Document any technical debt
  - Approve transition to Phase 3
  - **Acceptance Criteria**: Phase 2 complete and ready for UI development
  - **Owner**: @project-manager, @qa-checker

---

## Phase 3: Core UI Implementation (Week 3-4)

- [ ] Design app navigation structure
- [ ] Create splash screen and onboarding
- [ ] Implement home/menu screen
- [ ] Create item detail view
- [ ] Build shopping cart UI
- [ ] Implement search and filtering
- [ ] Add category browsing
- [ ] Design and implement app theme

## Phase 4: User Features (Week 5)

- [ ] User authentication (login/register)
- [ ] User profile management
- [ ] Address management
- [ ] Order history
- [ ] Favorites/wishlist
- [ ] Settings screen

## Phase 5: Order Flow (Week 6)

- [ ] Shopping cart functionality
- [ ] Checkout process
- [ ] Order summary and confirmation
- [ ] Payment integration (if applicable)
- [ ] Order tracking
- [ ] Order status updates

## Phase 6: Polish & Enhancement (Week 7)

- [ ] Add animations and transitions
- [ ] Implement loading states
- [ ] Add offline support
- [ ] Optimize images and assets
- [ ] Implement caching
- [ ] Add push notifications (Firebase)
- [ ] Error handling and user feedback

## Phase 7: Testing & QA (Week 8)

- [ ] Unit testing for business logic
- [ ] Widget testing for UI components
- [ ] Integration testing
- [ ] Manual testing on various devices
- [ ] Performance testing
- [ ] Security audit
- [ ] Accessibility review

## Phase 8: Release Preparation (Week 9)

- [ ] Generate app icons and splash screens
- [ ] Create Play Store listing (description, screenshots)
- [ ] Set up app signing keys
- [ ] Build release APK/AAB
- [ ] Test release build
- [ ] Prepare privacy policy
- [ ] Create user documentation

## Phase 9: Launch (Week 10)

- [ ] Submit to Google Play Store
- [ ] Monitor crash reports and analytics
- [ ] Gather user feedback
- [ ] Plan updates and improvements

## Technical Stack

- **Framework**: Flutter (Dart)
- **State Management**: Provider/Riverpod (TBD)
- **HTTP Client**: http or dio package
- **Local Storage**: shared_preferences, sqflite
- **Navigation**: go_router or flutter navigation 2.0
- **UI**: Material Design 3
- **Analytics**: Firebase Analytics
- **Crash Reporting**: Firebase Crashlytics
- **Push Notifications**: Firebase Cloud Messaging

## Key Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0              # API calls
  provider: ^6.1.1          # State management
  shared_preferences: ^2.2.2 # Local storage
  cached_network_image: ^3.3.1 # Image caching
  intl: ^0.19.0             # Internationalization
  firebase_core: ^2.24.2    # Firebase
  firebase_messaging: ^14.7.10 # Push notifications
```

## Agents to Use

1. **@project-manager**: Break down tasks, manage timeline
2. **@product-manager**: Define features, write user stories
3. **@developer**: Implement features and fix bugs
4. **@qa-checker**: Test functionality and find issues
5. **@end-user**: Validate UX and usability

## Success Criteria

- ✅ App successfully lists menu items from Gan Sipur
- ✅ Users can add items to cart and place orders
- ✅ App works on Android 6.0+ (API level 23+)
- ✅ App passes Google Play Store review
- ✅ No critical bugs or crashes
- ✅ Performance: App launches in < 3 seconds
- ✅ 4+ star rating target

## Risks & Mitigation

| Risk | Impact | Mitigation |
|------|--------|-----------|
| API access issues | High | Document API early, contact Gan Sipur team |
| Payment integration complexity | Medium | Use established payment SDKs |
| Device compatibility issues | Medium | Test on various devices/emulators |
| Play Store rejection | High | Follow all guidelines, prepare compliance docs |

## Task Summary

### Phase 1: Setup & Foundation
| Task | Sub-tasks | Effort | Status | Owner |
|------|-----------|--------|--------|-------|
| 1.1 Environment Setup | 4 | 4h | ✅ Complete | @developer |
| 1.2 Project Configuration | 3 | 4h | 🔄 In Progress | @developer |
| 1.3 Architecture Foundation | 4 | 4-6h | ⏳ Pending | @developer |
| 1.4 Documentation & Review | 2 | 2h | ⏳ Pending | @project-manager |
| **Total** | **13** | **12-16h** | | |

### Phase 2: API Integration & Data Layer
| Task | Sub-tasks | Effort | Status | Owner |
|------|-----------|--------|--------|-------|
| 2.1 API Analysis & Documentation | 3 | 6h | ⏳ Pending | @developer, @product-manager |
| 2.2 Data Models & Schema | 2 | 5h | ⏳ Pending | @developer |
| 2.3 HTTP Client & API Service | 3 | 6h | ⏳ Pending | @developer |
| 2.4 State Management Setup | 3 | 4h | ⏳ Pending | @developer |
| 2.5 Mock Data & Testing | 3 | 3-4h | ⏳ Pending | @developer, @qa-checker |
| 2.6 Phase 2 Review | 2 | 2h | ⏳ Pending | @project-manager |
| **Total** | **16** | **20-24h** | | |

## Next Actions

### Immediate (Current Sprint)
1. **@developer**: Complete task 1.2.1 - Configure Android build settings
2. **@developer**: Complete task 1.2.2 - Update app metadata
3. **@developer**: Complete task 1.2.3 - Configure project dependencies

### Short-term (This Week)
4. **@developer**: Start Phase 1.3 - Architecture Foundation
5. **@project-manager**: Review Phase 1 progress
6. **@product-manager**: Begin researching Gan Sipur API (task 2.1.1)

### Medium-term (Next Week)
7. Begin Phase 2: API Integration & Data Layer
8. **@qa-checker**: Prepare test cases for API integration

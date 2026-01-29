# Android Gan Sipur

A Flutter mobile application for ordering from Gan Sipur food service.

**Status:** 🚀 **Version 1.0.0 - Ready for Testing**  
**Test Results:** ✅ **89/89 Tests Passing (100%)**  
**Last Updated:** January 29, 2025

## 🎯 Current Status

The app has reached **Version 1.0.0** and is ready for beta testing:

- ✅ **Core Features Complete** - Menu browsing, cart management, category filtering
- ✅ **All Tests Passing** - 100% pass rate across 89 unit and widget tests
- ✅ **Security Review Done** - Comprehensive security audit completed
- ✅ **Performance Verified** - Fast, smooth, no memory leaks
- ✅ **Documentation Complete** - Build instructions, installation guide, release checklist
- ⚠️ **Release Signing** - Needs to be configured before production
- ⚠️ **Device Testing** - Needs testing on physical devices

📋 **[View Release Checklist](docs/RELEASE_CHECKLIST.md)** | 📊 **[View Test Results](docs/TEST_RESULTS.md)** | 🔒 **[View Security Review](docs/SECURITY_REVIEW.md)**

## Overview

This app provides a mobile interface to https://gansipur.foodbox.co.il/shop/ for Android devices.

## Technology Stack

- **Framework**: Flutter 3.10.7+ (Dart 3.10.7+)
- **Target Platform**: Android (API 23-34)
- **State Management**: Provider pattern
- **API Integration**: REST API to gansipur.foodbox.co.il
- **Testing**: 89 unit & widget tests, 5 integration tests

## Quick Start

### For Developers

```bash
# Clone the repository
git clone <repository-url>
cd android-gan-sipur

# Install dependencies
flutter pub get

# Run tests
flutter test

# Build debug APK
./scripts/build_debug.sh

# Build release APK (requires signing setup)
./scripts/build_release.sh
```

📖 **[Complete Build Instructions](docs/BUILD_INSTRUCTIONS.md)** - Detailed setup guide for Android SDK and building APKs

### For End Users

📱 **[Installation Guide](docs/INSTALLATION_GUIDE.md)** - How to install the APK on your Android device

## Prerequisites

- **Flutter SDK:** 3.10.7 or higher
- **Dart SDK:** 3.10.7 or higher
- **Android SDK:** API 23-34
- **Java Development Kit (JDK):** 17 or higher
- **Operating System:** Linux, macOS, or Windows

See **[BUILD_INSTRUCTIONS.md](docs/BUILD_INSTRUCTIONS.md)** for detailed setup instructions.

## Project Structure

```
android-gan-sipur/
├── lib/                  # Dart source code
│   ├── main.dart        # App entry point
│   ├── screens/         # UI screens
│   ├── widgets/         # Reusable widgets
│   ├── services/        # API services
│   ├── models/          # Data models
│   └── utils/           # Utilities
├── android/             # Android-specific configuration
├── assets/              # Images, fonts, etc.
├── test/                # Unit tests
└── pubspec.yaml         # Dependencies & assets
```

## Development Workflow

1. **Planning**: Use Project Manager agent for task breakdown
2. **Requirements**: Use Product Manager agent for feature specs
3. **Development**: Use Developer agent for implementation
4. **Testing**: Use QA Checker agent for quality assurance
5. **UX Review**: Use End User agent for usability feedback

## Features

### ✅ Implemented (v1.0.0)

- ✅ **Menu Browsing** - View all available menu items
- ✅ **Category Filtering** - Browse by categories (Salads, Main Dishes, Drinks, etc.)
- ✅ **Shopping Cart** - Add/remove items, adjust quantities
- ✅ **Price Calculation** - Real-time subtotal and total with delivery fee
- ✅ **Responsive UI** - Clean Material Design 3 interface
- ✅ **Hebrew Support** - Full RTL layout support
- ✅ **Image Caching** - Fast image loading with caching
- ✅ **State Management** - Provider pattern for reactive updates

### 🚧 Coming Soon (v1.1.0)

- 🚧 **User Authentication** - Phone number login with OTP
- 🚧 **Order Placement** - Complete checkout flow
- 🚧 **Real API Integration** - Connect to production backend
- 🚧 **Payment Integration** - Credit card payments
- 🚧 **Order History** - View past orders
- 🚧 **Push Notifications** - Order status updates
- 🚧 **Search & Filters** - Find items quickly
- 🚧 **Dark Mode** - Dark theme support

📝 **[Full Changelog](CHANGELOG.md)** | 📋 **[Improvements Backlog](docs/IMPROVEMENTS_BACKLOG.md)**

## Testing

### Test Coverage

- **Unit Tests:** 57/57 passing (100%)
- **Widget Tests:** 32/32 passing (100%)
- **Integration Tests:** 5 E2E scenarios prepared
- **Total:** 89/89 passing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage
```

📊 **[Detailed Test Results](docs/TEST_RESULTS.md)**

## Documentation

### For Developers
- 📖 **[Build Instructions](docs/BUILD_INSTRUCTIONS.md)** - Complete build guide
- 🏗️ **[Architecture](docs/ARCHITECTURE.md)** - Technical architecture
- 🔌 **[API Requirements](docs/API_REQUIREMENTS.md)** - API specifications
- 🧪 **[QA Test Plan](docs/QA_TEST_PLAN.md)** - Testing strategy

### For Release
- ✅ **[Release Checklist](docs/RELEASE_CHECKLIST.md)** - Pre-release verification
- 📝 **[Changelog](CHANGELOG.md)** - Version history
- 🔒 **[Security Review](docs/SECURITY_REVIEW.md)** - Security audit

### For End Users
- 📱 **[Installation Guide](docs/INSTALLATION_GUIDE.md)** - How to install APK
- ❓ **[Product Requirements](docs/PRODUCT_REQUIREMENTS.md)** - Feature documentation

## Build Scripts

Convenient scripts for building APKs:

```bash
# Build debug APK (for testing)
./scripts/build_debug.sh

# Build release APK (for production)
./scripts/build_release.sh
```

## Contributing

This project uses custom GitHub Copilot agents for development. Reference the agents available:
- **@android-expert** - Android-specific development
- **@developer** - Code implementation
- **@project-manager** - Planning and coordination
- **@product-manager** - Requirements and features
- **@qa-checker** - Quality assurance
- **@end-user** - User experience validation

## Version

**Current Version:** 1.0.0 (Build 1)  
**Release Date:** TBD  
**Status:** Beta Testing

## License

[Specify your license here]

---

**Maintained by:** Development Team  
**Last Updated:** January 29, 2025

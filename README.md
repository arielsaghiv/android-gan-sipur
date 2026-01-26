# Android Gan Sipur

A Flutter mobile application for ordering from Gan Sipur food service.

## Overview

This app provides a mobile interface to https://gansipur.foodbox.co.il/shop/ for Android devices.

## Technology Stack

- **Framework**: Flutter (Dart)
- **Target Platform**: Android (Play Store)
- **API Integration**: REST API to gansipur.foodbox.co.il

## Prerequisites

- Flutter SDK (latest stable version)
- Android Studio / VS Code with Flutter extensions
- Android SDK
- Java Development Kit (JDK)

## Setup Instructions

### 1. Install Flutter

If Flutter is not installed, follow the official guide:
```bash
# Download Flutter SDK
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor
```

### 2. Create Flutter Project

Once Flutter is installed, initialize the project:
```bash
cd /home/ariels/Documents/git/android-gan-sipur
flutter create . --org il.co.foodbox.gansipur --platforms android
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
# Run on connected device/emulator
flutter run

# Build for release
flutter build apk --release
```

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

## Features Roadmap

- [ ] Browse menu items from Gan Sipur
- [ ] View item details and prices
- [ ] Shopping cart functionality
- [ ] User authentication
- [ ] Order placement and tracking
- [ ] Payment integration
- [ ] Order history
- [ ] Push notifications

## Contributing

This project uses custom GitHub Copilot agents for development. Reference the agents available:
- **@developer** - Code implementation
- **@project-manager** - Planning and coordination
- **@product-manager** - Requirements and features
- **@qa-checker** - Quality assurance
- **@end-user** - User experience validation

## License

[Specify your license here]

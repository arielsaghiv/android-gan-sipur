# Test Documentation

This directory contains all automated tests for the Gan Sipur application.

## Test Structure

```
test/
├── unit/                      # Unit tests for business logic
│   ├── models/               # Model tests
│   │   ├── menu_item_test.dart
│   │   └── cart_item_test.dart
│   └── providers/            # Provider tests
│       ├── cart_provider_test.dart
│       └── menu_provider_test.dart
├── widgets/                   # Widget tests for UI components
│   ├── custom_button_test.dart
│   ├── cart_screen_test.dart
│   └── menu_screen_test.dart
└── README.md                  # This file

integration_test/
└── app_test.dart             # End-to-end integration tests
```

## Running Tests

### Run All Unit and Widget Tests

```bash
flutter test
```

### Run Specific Test File

```bash
flutter test test/unit/models/menu_item_test.dart
```

### Run Tests with Coverage

```bash
flutter test --coverage
```

### Run Integration Tests

```bash
# Run on connected device or emulator
flutter test integration_test/app_test.dart

# Run on specific device
flutter test integration_test/app_test.dart -d <device_id>
```

### View Test Results

After running tests with coverage:

```bash
# Generate HTML coverage report (requires lcov)
genhtml coverage/lcov.info -o coverage/html

# Open coverage report
open coverage/html/index.html
```

## Test Categories

### Unit Tests

Unit tests verify individual components in isolation:

- **Model Tests**: Verify data models, serialization, and business logic
- **Provider Tests**: Test state management and business operations

### Widget Tests

Widget tests verify UI components and their interactions:

- **Custom Button Test**: Tests button states, loading, disabled, outlined variants
- **Cart Screen Test**: Tests cart display, item management, calculations
- **Menu Screen Test**: Tests menu display, filtering, navigation

### Integration Tests

Integration tests verify complete user flows:

- App launch and navigation
- Menu browsing and item selection
- Adding items to cart
- Cart operations (add, remove, update quantity)
- Checkout flow
- Total calculation with delivery fee

## Test Best Practices

1. **Arrange-Act-Assert**: Structure tests clearly
2. **Test Names**: Use descriptive names that explain what is being tested
3. **Test Independence**: Each test should be independent and not rely on others
4. **setUp/tearDown**: Use setUp for common initialization
5. **Mock External Dependencies**: Use mocks for external services
6. **Test Edge Cases**: Test boundary conditions and error cases

## Writing New Tests

### Unit Test Template

```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FeatureName', () {
    setUp(() {
      // Initialize test dependencies
    });

    test('should do something', () {
      // Arrange
      final input = 'test';
      
      // Act
      final result = doSomething(input);
      
      // Assert
      expect(result, expectedValue);
    });
  });
}
```

### Widget Test Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WidgetName', () {
    testWidgets('should display correctly', (tester) async {
      // Arrange
      await tester.pumpWidget(
        MaterialApp(
          home: YourWidget(),
        ),
      );

      // Assert
      expect(find.text('Expected Text'), findsOneWidget);
    });
  });
}
```

### Integration Test Template

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Feature E2E Test', () {
    testWidgets('complete user flow', (tester) async {
      // Launch app and perform actions
      app.main();
      await tester.pumpAndSettle();

      // Verify results
      expect(find.text('Expected'), findsOneWidget);
    });
  });
}
```

## Continuous Integration

Tests are automatically run on:
- Pull requests
- Commits to main branch
- Before deployment

## Troubleshooting

### Tests Failing Locally

1. Ensure dependencies are up to date: `flutter pub get`
2. Clean build: `flutter clean && flutter pub get`
3. Check Flutter version: `flutter --version`

### Integration Tests Not Running

1. Ensure device/emulator is connected: `flutter devices`
2. Check device has sufficient space and memory
3. Restart emulator if tests hang

### Coverage Issues

1. Ensure lcov is installed: `brew install lcov` (macOS) or `apt-get install lcov` (Linux)
2. Generate coverage: `flutter test --coverage`
3. Check coverage/lcov.info file exists

## Test Coverage Goals

- **Unit Tests**: 80%+ coverage
- **Widget Tests**: Critical UI paths covered
- **Integration Tests**: Main user flows covered

## Additional Resources

- [Flutter Testing Documentation](https://flutter.dev/docs/testing)
- [Widget Testing Guide](https://flutter.dev/docs/cookbook/testing/widget/introduction)
- [Integration Testing Guide](https://flutter.dev/docs/testing/integration-tests)

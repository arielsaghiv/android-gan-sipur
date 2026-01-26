# Setup Guide for Android Gan Sipur

## Step 1: Install Flutter

### Linux Installation

```bash
# Install required dependencies
sudo apt-get update
sudo apt-get install curl git unzip xz-utils zip libglu1-mesa

# Download Flutter
cd ~
git clone https://github.com/flutter/flutter.git -b stable

# Add to PATH (add to ~/.bashrc or ~/.zshrc)
export PATH="$HOME/flutter/bin:$PATH"

# Reload shell
source ~/.bashrc

# Run Flutter doctor to check setup
flutter doctor
```

### Accept Android Licenses

```bash
flutter doctor --android-licenses
```

## Step 2: Initialize the Flutter Project

```bash
cd /home/ariels/Documents/git/android-gan-sipur

# Create Flutter project in current directory
flutter create . --org il.co.foodbox.gansipur --platforms android --project-name android_gan_sipur

# Get dependencies
flutter pub get
```

## Step 3: Configure Android

1. Open Android Studio
2. Go to Tools > SDK Manager
3. Install Android SDK 33+ (recommended)
4. Install SDK Build Tools
5. Install Android Emulator (for testing)

## Step 4: Test the Installation

```bash
# Check everything is working
flutter doctor -v

# Create/start an emulator or connect a device
flutter emulators --launch <emulator_id>
# OR connect physical device via USB with USB debugging enabled

# Run the app
flutter run
```

## Step 5: Development Setup

### Recommended VS Code Extensions

- Flutter
- Dart
- GitHub Copilot

### Recommended Android Studio Plugins

- Flutter
- Dart

## Next Steps

Once the Flutter project is initialized, you can:

1. **Plan the project**: Use the Project Manager agent
   ```
   @project-manager help me create a detailed project plan for the Gan Sipur app
   ```

2. **Define features**: Use the Product Manager agent
   ```
   @product-manager define user stories and requirements for a food ordering app
   ```

3. **Start coding**: Use the Developer agent
   ```
   @developer implement the main app structure and navigation
   ```

## Troubleshooting

### Flutter doctor issues

- **Android toolchain**: Install Android Studio and run `flutter doctor --android-licenses`
- **cmdline-tools not found**: In Android Studio, go to SDK Manager > SDK Tools > Install "Android SDK Command-line Tools"

### Build errors

```bash
# Clean build
flutter clean
flutter pub get
flutter run
```

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Material Design for Flutter](https://flutter.dev/docs/development/ui/widgets/material)
- [HTTP Package for API calls](https://pub.dev/packages/http)

# Build Instructions - Gan Sipur Android App

**Version:** 1.0.0  
**Last Updated:** January 29, 2025

This guide provides complete step-by-step instructions for building the Gan Sipur Android app from source.

---

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Android SDK Installation](#android-sdk-installation)
3. [Environment Setup](#environment-setup)
4. [Project Setup](#project-setup)
5. [Building Debug APK](#building-debug-apk)
6. [Building Release APK](#building-release-apk)
7. [Testing the APK](#testing-the-apk)
8. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before building, ensure you have:
- **Operating System:** Linux, macOS, or Windows
- **RAM:** 8GB minimum (16GB recommended)
- **Disk Space:** 10GB free space
- **Internet Connection:** For downloading dependencies

---

## Android SDK Installation

### Option 1: Android Studio (Recommended)

1. **Download Android Studio:**
   - Visit: https://developer.android.com/studio
   - Download the latest stable version for your OS

2. **Install Android Studio:**
   ```bash
   # Linux
   tar -xzf android-studio-*.tar.gz
   cd android-studio/bin
   ./studio.sh
   
   # macOS
   # Open the .dmg file and drag Android Studio to Applications
   
   # Windows
   # Run the .exe installer
   ```

3. **Install Android SDK:**
   - Open Android Studio
   - Go to **Tools → SDK Manager**
   - Install:
     - ✅ Android SDK Platform 34 (Android 14)
     - ✅ Android SDK Build-Tools 34.0.0
     - ✅ Android SDK Platform-Tools
     - ✅ Android SDK Command-line Tools
     - ✅ Android Emulator (optional, for testing)

### Option 2: Command-Line Tools Only

1. **Download Command-Line Tools:**
   ```bash
   # Linux
   wget https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
   
   # macOS
   wget https://dl.google.com/android/repository/commandlinetools-mac-11076708_latest.zip
   ```

2. **Extract and Setup:**
   ```bash
   mkdir -p ~/Android/Sdk/cmdline-tools
   unzip commandlinetools-*.zip -d ~/Android/Sdk/cmdline-tools
   mv ~/Android/Sdk/cmdline-tools/cmdline-tools ~/Android/Sdk/cmdline-tools/latest
   ```

3. **Install Required Packages:**
   ```bash
   ~/Android/Sdk/cmdline-tools/latest/bin/sdkmanager "platform-tools" "platforms;android-34" "build-tools;34.0.0"
   ```

---

## Environment Setup

### 1. Set ANDROID_HOME Environment Variable

Add these lines to your shell configuration file:

**Linux/macOS (~/.bashrc or ~/.zshrc):**
```bash
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/build-tools/34.0.0
```

**Windows (System Environment Variables):**
```
ANDROID_HOME = C:\Users\YourUsername\AppData\Local\Android\Sdk
Path = %ANDROID_HOME%\platform-tools;%ANDROID_HOME%\cmdline-tools\latest\bin
```

### 2. Apply Changes

```bash
# Linux/macOS
source ~/.bashrc  # or source ~/.zshrc

# Windows
# Close and reopen Command Prompt/PowerShell
```

### 3. Verify Installation

```bash
# Check Android SDK
adb version
# Should show: Android Debug Bridge version X.X.X

# Check sdkmanager
sdkmanager --version
# Should show version number

# Check environment variable
echo $ANDROID_HOME  # Linux/macOS
echo %ANDROID_HOME%  # Windows
```

### 4. Install Flutter

```bash
# Download Flutter
git clone https://github.com/flutter/flutter.git -b stable ~/flutter

# Add to PATH
export PATH="$PATH:$HOME/flutter/bin"  # Linux/macOS

# Verify installation
flutter doctor

# Accept Android licenses
flutter doctor --android-licenses
```

---

## Project Setup

### 1. Clone Repository

```bash
cd ~/Documents/git
git clone <repository-url> android-gan-sipur
cd android-gan-sipur
```

### 2. Install Dependencies

```bash
flutter pub get
```

This will install:
- `http: ^1.1.0` - HTTP client
- `provider: ^6.1.1` - State management
- `shared_preferences: ^2.2.2` - Local storage
- `cached_network_image: ^3.3.1` - Image caching
- `intl: ^0.19.0` - Internationalization

### 3. Verify Flutter Doctor

```bash
flutter doctor -v
```

Expected output:
```
[✓] Flutter (Channel stable, 3.x.x)
[✓] Android toolchain - develop for Android devices (Android SDK version 34.0.0)
[✓] Android Studio (version 2024.x)
[!] Connected device (No devices available)
```

---

## Building Debug APK

Debug builds are used for development and testing. They are **NOT suitable for production**.

### Using Build Script (Recommended)

```bash
./scripts/build_debug.sh
```

### Manual Build

```bash
# Clean previous builds
flutter clean
flutter pub get

# Build debug APK
flutter build apk --debug

# Output location
# build/app/outputs/flutter-apk/app-debug.apk
```

### Debug APK Characteristics
- ✅ Larger file size (~50-80 MB)
- ✅ Debug symbols included
- ✅ Not optimized
- ✅ Signed with debug keystore
- ✅ Can be installed on any device
- ❌ **DO NOT publish to Play Store**

---

## Building Release APK

Release builds are optimized for production. They require **proper signing**.

### Step 1: Create Release Keystore

⚠️ **IMPORTANT:** Keep your keystore file secure. If you lose it, you cannot update your app on Play Store.

```bash
# Create keystore
keytool -genkey -v -keystore ~/release-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias gansipur-release

# You'll be prompted for:
# - Keystore password (remember this!)
# - Key password (can be same as keystore password)
# - Your name, organization, city, country

# Move keystore to project (but don't commit it!)
cp ~/release-keystore.jks android/
```

### Step 2: Create key.properties File

```bash
# Create from template
cp android/key.properties.example android/key.properties

# Edit the file
nano android/key.properties
```

Add your actual values:
```properties
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=gansipur-release
storeFile=release-keystore.jks
```

⚠️ **SECURITY:** Never commit `key.properties` or `release-keystore.jks` to git (they're already in .gitignore).

### Step 3: Update build.gradle.kts

Edit `android/app/build.gradle.kts`:

```kotlin
// Add before android {} block
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    // ... existing config ...
    
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

### Step 4: Create ProGuard Rules

Create `android/app/proguard-rules.pro`:
```proguard
# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Application classes that will be serialized/deserialized
-keepclassmembers class * {
    @com.google.gson.annotations.SerializedName <fields>;
}

# Keep MenuItem and CartItem models
-keep class il.co.foodbox.gansipur.android_gan_sipur.models.** { *; }
```

### Step 5: Build Release APK

Using build script (recommended):
```bash
./scripts/build_release.sh
```

Manual build:
```bash
# Clean previous builds
flutter clean
flutter pub get

# Build release APK with obfuscation
flutter build apk --release --obfuscate --split-debug-info=build/debug-info

# Output location
# build/app/outputs/flutter-apk/app-release.apk
```

### Release APK Characteristics
- ✅ Smaller file size (~20-30 MB)
- ✅ Code obfuscated
- ✅ Resources optimized
- ✅ Signed with your release key
- ✅ Ready for Play Store
- ✅ Production-ready

---

## Testing the APK

### Method 1: Install on Physical Device

1. **Enable Developer Options:**
   - Go to Settings → About Phone
   - Tap "Build Number" 7 times
   - Go back to Settings → Developer Options
   - Enable "USB Debugging"

2. **Connect Device:**
   ```bash
   # Check if device is detected
   adb devices
   
   # Should show:
   # List of devices attached
   # ABC123XYZ    device
   ```

3. **Install APK:**
   ```bash
   # Debug APK
   adb install build/app/outputs/flutter-apk/app-debug.apk
   
   # Release APK
   adb install build/app/outputs/flutter-apk/app-release.apk
   
   # Force reinstall (if app already exists)
   adb install -r build/app/outputs/flutter-apk/app-release.apk
   ```

### Method 2: Install on Emulator

1. **Create Emulator:**
   ```bash
   # List available system images
   sdkmanager --list | grep system-images
   
   # Install system image
   sdkmanager "system-images;android-34;google_apis;x86_64"
   
   # Create AVD
   avdmanager create avd -n Pixel_6_API_34 -k "system-images;android-34;google_apis;x86_64"
   ```

2. **Start Emulator:**
   ```bash
   emulator -avd Pixel_6_API_34
   ```

3. **Install APK:**
   ```bash
   adb install build/app/outputs/flutter-apk/app-release.apk
   ```

### Method 3: Transfer APK to Device

1. **Copy APK:**
   ```bash
   # Via email, cloud storage, or direct transfer
   cp build/app/outputs/flutter-apk/app-release.apk ~/Downloads/
   ```

2. **Install on Device:**
   - Open file manager on Android device
   - Navigate to Downloads
   - Tap the APK file
   - Follow installation prompts
   - May need to enable "Install from Unknown Sources"

### Verify Installation

```bash
# Check if app is installed
adb shell pm list packages | grep gansipur

# Should show:
# package:il.co.foodbox.gansipur.android_gan_sipur

# Launch app
adb shell am start -n il.co.foodbox.gansipur.android_gan_sipur/.MainActivity

# View logs
adb logcat | grep flutter
```

---

## Troubleshooting

### Issue: "ANDROID_HOME not found"

**Solution:**
```bash
# Check if variable is set
echo $ANDROID_HOME

# If empty, add to shell config
echo 'export ANDROID_HOME=$HOME/Android/Sdk' >> ~/.bashrc
source ~/.bashrc
```

### Issue: "SDK location not found"

**Solution:**
Create `android/local.properties`:
```properties
sdk.dir=/home/username/Android/Sdk
```

### Issue: "License not accepted"

**Solution:**
```bash
flutter doctor --android-licenses
# Press 'y' to accept all licenses
```

### Issue: "Gradle build failed"

**Solution:**
```bash
# Clean and rebuild
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter build apk --debug
```

### Issue: "Unable to find bundletool"

**Solution:**
```bash
# Update Flutter
flutter upgrade
flutter doctor -v
```

### Issue: "App not installing on device"

**Solution:**
```bash
# Uninstall old version first
adb uninstall il.co.foodbox.gansipur.android_gan_sipur

# Reinstall
adb install build/app/outputs/flutter-apk/app-release.apk
```

### Issue: "Keystore was tampered with, or password was incorrect"

**Solution:**
- Verify password in `key.properties`
- Check keystore file path
- Ensure keystore file exists and hasn't been corrupted

### Issue: "Build tools version X.X.X is missing"

**Solution:**
```bash
# Install missing build tools
sdkmanager "build-tools;34.0.0"
```

### Issue: "Execution failed for task ':app:lintVitalRelease'"

**Solution:**
Add to `android/build.gradle.kts`:
```kotlin
android {
    lintOptions {
        checkReleaseBuilds false
        abortOnError false
    }
}
```

---

## Build Artifacts

### Debug Build
- **Location:** `build/app/outputs/flutter-apk/app-debug.apk`
- **Size:** ~50-80 MB
- **Signing:** Debug keystore (auto-generated)
- **Use Case:** Development and testing

### Release Build
- **Location:** `build/app/outputs/flutter-apk/app-release.apk`
- **Size:** ~20-30 MB
- **Signing:** Your release keystore
- **Use Case:** Production deployment

### Build Info
- **Location:** `build/app/outputs/flutter-apk/output-metadata.json`
- Contains version info and build details

---

## Additional Commands

### Check APK Details
```bash
# View APK information
aapt dump badging build/app/outputs/flutter-apk/app-release.apk | grep package

# Check APK size
ls -lh build/app/outputs/flutter-apk/app-release.apk

# Verify signing
jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release.apk
```

### Clean Builds
```bash
# Clean Flutter build cache
flutter clean

# Clean Gradle cache
cd android && ./gradlew clean && cd ..

# Clean everything
flutter clean && cd android && ./gradlew clean && cd ..
```

### Build for Different Architectures
```bash
# Build for specific ABI
flutter build apk --target-platform android-arm64
flutter build apk --target-platform android-arm

# Build split APKs (smaller individual files)
flutter build apk --split-per-abi
```

---

## Next Steps

After successfully building:
1. ✅ Test the APK thoroughly on multiple devices
2. ✅ Review the [Release Checklist](RELEASE_CHECKLIST.md)
3. ✅ Follow the [Installation Guide](INSTALLATION_GUIDE.md) for end users
4. ✅ Prepare for Play Store submission

---

## References

- [Flutter Build Documentation](https://docs.flutter.dev/deployment/android)
- [Android App Signing](https://developer.android.com/studio/publish/app-signing)
- [ProGuard Configuration](https://www.guardsquare.com/manual/configuration)
- [Android SDK Tools](https://developer.android.com/studio/command-line)

---

**Document Version:** 1.0.0  
**Last Updated:** January 29, 2025  
**Maintained By:** Development Team

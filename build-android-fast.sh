#!/bin/bash
# Optimized Android APK build script

export PATH="$PATH:/home/ariels/flutter/bin"

echo "🤖 Building Android APK with optimizations..."
echo ""
echo "Tips for faster builds:"
echo "  - First build is always slow (downloads dependencies)"
echo "  - Subsequent builds use Gradle cache and are much faster"
echo "  - Use 'flutter run' instead of 'flutter build' for development"
echo ""

# Build in debug mode (faster, for testing)
if [ "$1" == "debug" ]; then
    echo "Building DEBUG APK (faster)..."
    flutter build apk --debug
    echo ""
    echo "✅ Debug APK: build/app/outputs/flutter-apk/app-debug.apk"
else
    # Build release APK
    echo "Building RELEASE APK (optimized, slower)..."
    flutter build apk --release --split-per-abi
    echo ""
    echo "✅ Release APKs in: build/app/outputs/flutter-apk/"
    echo "   - app-armeabi-v7a-release.apk (32-bit ARM)"
    echo "   - app-arm64-v8a-release.apk (64-bit ARM - most common)"
    echo "   - app-x86_64-release.apk (64-bit Intel/AMD)"
fi

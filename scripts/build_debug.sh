#!/bin/bash

# Build Debug APK Script for Gan Sipur Android App
# This script builds a debug version of the app for development and testing
# Debug APKs are NOT suitable for production release

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Header
echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Gan Sipur - Debug Build Script       ║${NC}"
echo -e "${BLUE}║  Version 1.0.0                         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo -e "${RED}❌ Error: Flutter is not installed or not in PATH${NC}"
    echo "Please install Flutter: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo -e "${GREEN}✓${NC} Flutter is installed"
echo ""

# Check Flutter version
echo -e "${BLUE}Checking Flutter version...${NC}"
flutter --version | head -n 1
echo ""

# Check Android SDK
if [ -z "$ANDROID_HOME" ]; then
    echo -e "${YELLOW}⚠ Warning: ANDROID_HOME is not set${NC}"
    echo "Build may fail if Android SDK is not properly configured"
    echo ""
else
    echo -e "${GREEN}✓${NC} ANDROID_HOME: $ANDROID_HOME"
    echo ""
fi

# Run Flutter doctor
echo -e "${BLUE}Running Flutter doctor...${NC}"
flutter doctor --android-licenses 2>&1 | head -n 5
echo ""

# Clean previous builds
echo -e "${BLUE}Cleaning previous builds...${NC}"
flutter clean
echo -e "${GREEN}✓${NC} Clean complete"
echo ""

# Get dependencies
echo -e "${BLUE}Getting dependencies...${NC}"
flutter pub get
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓${NC} Dependencies installed"
else
    echo -e "${RED}❌ Failed to get dependencies${NC}"
    exit 1
fi
echo ""

# Run static analysis (optional but recommended)
echo -e "${BLUE}Running static analysis...${NC}"
flutter analyze --no-fatal-infos | tail -n 10
echo ""

# Build debug APK
echo -e "${BLUE}Building debug APK...${NC}"
echo -e "${YELLOW}This may take 2-3 minutes...${NC}"
echo ""

START_TIME=$(date +%s)

flutter build apk --debug

BUILD_EXIT_CODE=$?
END_TIME=$(date +%s)
BUILD_DURATION=$((END_TIME - START_TIME))

echo ""

# Check if build was successful
if [ $BUILD_EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║         BUILD SUCCESSFUL! 🎉           ║${NC}"
    echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
    echo ""
    
    # Show APK location and size
    APK_PATH="build/app/outputs/flutter-apk/app-debug.apk"
    
    if [ -f "$APK_PATH" ]; then
        APK_SIZE=$(du -h "$APK_PATH" | cut -f1)
        echo -e "${BLUE}APK Location:${NC} $APK_PATH"
        echo -e "${BLUE}APK Size:${NC} $APK_SIZE"
        echo -e "${BLUE}Build Time:${NC} ${BUILD_DURATION}s"
        echo ""
        
        # Show APK details
        echo -e "${BLUE}APK Details:${NC}"
        echo "  • Type: Debug"
        echo "  • Signing: Debug keystore (auto-generated)"
        echo "  • Optimized: No"
        echo "  • Obfuscated: No"
        echo "  • Suitable for: Development and testing only"
        echo ""
        
        # Installation instructions
        echo -e "${YELLOW}Installation:${NC}"
        echo "  adb install $APK_PATH"
        echo ""
        echo -e "${YELLOW}Or reinstall:${NC}"
        echo "  adb install -r $APK_PATH"
        echo ""
        
        # Warning
        echo -e "${RED}⚠ WARNING:${NC}"
        echo "  This is a DEBUG build. Do NOT use for production!"
        echo "  For production, use: ./scripts/build_release.sh"
        echo ""
        
    else
        echo -e "${RED}❌ APK file not found at expected location${NC}"
        exit 1
    fi
else
    echo -e "${RED}╔════════════════════════════════════════╗${NC}"
    echo -e "${RED}║           BUILD FAILED! ❌             ║${NC}"
    echo -e "${RED}╚════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${YELLOW}Troubleshooting:${NC}"
    echo "  1. Check error messages above"
    echo "  2. Run 'flutter doctor' to check setup"
    echo "  3. Run 'flutter clean' and try again"
    echo "  4. Check Android SDK is properly installed"
    echo "  5. See docs/BUILD_INSTRUCTIONS.md for detailed help"
    echo ""
    exit 1
fi

# Success
echo -e "${GREEN}✓ Debug build completed successfully!${NC}"
echo ""

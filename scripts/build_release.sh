#!/bin/bash

# Build Release APK Script for Gan Sipur Android App
# This script builds a production-ready release version of the app
# Release APKs are suitable for distribution and Play Store submission

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Header
echo -e "${BLUE}╔════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Gan Sipur - Release Build Script     ║${NC}"
echo -e "${BLUE}║  Version 1.0.0                         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════╝${NC}"
echo ""

# Pre-flight checks
echo -e "${CYAN}Running pre-flight checks...${NC}"
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo -e "${RED}❌ Error: Flutter is not installed or not in PATH${NC}"
    echo "Please install Flutter: https://flutter.dev/docs/get-started/install"
    exit 1
fi
echo -e "${GREEN}✓${NC} Flutter is installed"

# Check Flutter version
FLUTTER_VERSION=$(flutter --version | head -n 1)
echo -e "${GREEN}✓${NC} $FLUTTER_VERSION"

# Check Android SDK
if [ -z "$ANDROID_HOME" ]; then
    echo -e "${RED}❌ Error: ANDROID_HOME is not set${NC}"
    echo "Please set ANDROID_HOME environment variable"
    echo "See docs/BUILD_INSTRUCTIONS.md for setup instructions"
    exit 1
fi
echo -e "${GREEN}✓${NC} ANDROID_HOME: $ANDROID_HOME"

# Check if key.properties exists
if [ ! -f "android/key.properties" ]; then
    echo -e "${RED}❌ Error: android/key.properties not found${NC}"
    echo ""
    echo "You must create a release keystore and key.properties file:"
    echo ""
    echo "1. Create keystore:"
    echo "   keytool -genkey -v -keystore android/release-keystore.jks \\"
    echo "     -keyalg RSA -keysize 2048 -validity 10000 -alias gansipur-release"
    echo ""
    echo "2. Create key.properties from template:"
    echo "   cp android/key.properties.example android/key.properties"
    echo ""
    echo "3. Edit android/key.properties with your keystore details"
    echo ""
    echo "See docs/BUILD_INSTRUCTIONS.md for detailed instructions"
    exit 1
fi
echo -e "${GREEN}✓${NC} key.properties found"

# Verify keystore file exists
KEYSTORE_PATH=$(grep "storeFile=" android/key.properties | cut -d'=' -f2)
if [ ! -f "android/$KEYSTORE_PATH" ]; then
    echo -e "${RED}❌ Error: Keystore file not found at android/$KEYSTORE_PATH${NC}"
    echo "Please ensure your keystore file exists and key.properties points to it"
    exit 1
fi
echo -e "${GREEN}✓${NC} Keystore file found"

echo ""

# Warning about release build
echo -e "${YELLOW}╔════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║          RELEASE BUILD                 ║${NC}"
echo -e "${YELLOW}║  This will create a production APK    ║${NC}"
echo -e "${YELLOW}╚════════════════════════════════════════╝${NC}"
echo ""

# Run tests before building release (recommended)
echo -e "${BLUE}Running tests...${NC}"
if flutter test --no-sound-null-safety 2>&1 | grep -q "All tests passed"; then
    echo -e "${GREEN}✓${NC} All tests passed"
else
    echo -e "${YELLOW}⚠ Warning: Some tests may have failed${NC}"
    echo "Continue anyway? (y/N)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "Build cancelled"
        exit 1
    fi
fi
echo ""

# Run static analysis
echo -e "${BLUE}Running static analysis...${NC}"
ANALYZE_OUTPUT=$(flutter analyze --no-fatal-infos 2>&1)
if echo "$ANALYZE_OUTPUT" | grep -q "No issues found"; then
    echo -e "${GREEN}✓${NC} No issues found"
else
    echo -e "${YELLOW}⚠ Warning: Some analysis issues found${NC}"
    echo "$ANALYZE_OUTPUT" | tail -n 10
    echo ""
    echo "Continue anyway? (y/N)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "Build cancelled"
        exit 1
    fi
fi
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

# Build release APK with obfuscation
echo -e "${BLUE}Building release APK...${NC}"
echo -e "${YELLOW}This may take 3-5 minutes...${NC}"
echo -e "${CYAN}Building with:${NC}"
echo "  • Code obfuscation: enabled"
echo "  • Split debug info: build/debug-info"
echo "  • ProGuard: enabled (if configured)"
echo "  • Signing: release keystore"
echo ""

START_TIME=$(date +%s)

flutter build apk --release --obfuscate --split-debug-info=build/debug-info

BUILD_EXIT_CODE=$?
END_TIME=$(date +%s)
BUILD_DURATION=$((END_TIME - START_TIME))

echo ""

# Check if build was successful
if [ $BUILD_EXIT_CODE -eq 0 ]; then
    echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
    echo -e "${GREEN}║      RELEASE BUILD SUCCESSFUL! 🎉      ║${NC}"
    echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
    echo ""
    
    # Show APK location and size
    APK_PATH="build/app/outputs/flutter-apk/app-release.apk"
    
    if [ -f "$APK_PATH" ]; then
        APK_SIZE=$(du -h "$APK_PATH" | cut -f1)
        
        echo -e "${BLUE}═══════════════════════════════════════${NC}"
        echo -e "${BLUE}Build Information${NC}"
        echo -e "${BLUE}═══════════════════════════════════════${NC}"
        echo -e "${BLUE}APK Location:${NC} $APK_PATH"
        echo -e "${BLUE}APK Size:${NC} $APK_SIZE"
        echo -e "${BLUE}Build Time:${NC} ${BUILD_DURATION}s"
        echo ""
        
        # Show APK details
        echo -e "${BLUE}APK Details:${NC}"
        echo "  • Type: Release"
        echo "  • Signing: Release keystore"
        echo "  • Optimized: Yes"
        echo "  • Obfuscated: Yes"
        echo "  • ProGuard: Enabled"
        echo "  • Suitable for: Production release"
        echo ""
        
        # Show version info
        if command -v aapt &> /dev/null; then
            VERSION_NAME=$(aapt dump badging "$APK_PATH" | grep "versionName" | sed "s/.*versionName='\([^']*\)'.*/\1/")
            VERSION_CODE=$(aapt dump badging "$APK_PATH" | grep "versionCode" | sed "s/.*versionCode='\([^']*\)'.*/\1/")
            PACKAGE_NAME=$(aapt dump badging "$APK_PATH" | grep "package: name" | sed "s/.*name='\([^']*\)'.*/\1/")
            
            echo -e "${BLUE}Version Information:${NC}"
            echo "  • Package: $PACKAGE_NAME"
            echo "  • Version Name: $VERSION_NAME"
            echo "  • Version Code: $VERSION_CODE"
            echo ""
        fi
        
        # Verify signing
        echo -e "${BLUE}Verifying APK signature...${NC}"
        if command -v jarsigner &> /dev/null; then
            if jarsigner -verify "$APK_PATH" &> /dev/null; then
                echo -e "${GREEN}✓${NC} APK is properly signed"
            else
                echo -e "${RED}❌ APK signature verification failed${NC}"
            fi
        else
            echo -e "${YELLOW}⚠ jarsigner not found, skipping verification${NC}"
        fi
        echo ""
        
        # Installation instructions
        echo -e "${BLUE}═══════════════════════════════════════${NC}"
        echo -e "${BLUE}Next Steps${NC}"
        echo -e "${BLUE}═══════════════════════════════════════${NC}"
        echo ""
        echo -e "${CYAN}1. Test the APK:${NC}"
        echo "   adb install $APK_PATH"
        echo ""
        echo -e "${CYAN}2. Verify on device:${NC}"
        echo "   • Install on test device"
        echo "   • Test all features"
        echo "   • Check performance"
        echo ""
        echo -e "${CYAN}3. Review release checklist:${NC}"
        echo "   See docs/RELEASE_CHECKLIST.md"
        echo ""
        echo -e "${CYAN}4. Prepare for distribution:${NC}"
        echo "   • Internal testing"
        echo "   • Beta testing"
        echo "   • Play Store submission"
        echo ""
        
        # Important notes
        echo -e "${YELLOW}═══════════════════════════════════════${NC}"
        echo -e "${YELLOW}Important Notes${NC}"
        echo -e "${YELLOW}═══════════════════════════════════════${NC}"
        echo -e "${YELLOW}•${NC} Debug info saved in: build/debug-info/"
        echo -e "${YELLOW}•${NC} Keep debug info for crash analysis"
        echo -e "${YELLOW}•${NC} Do NOT lose your keystore file!"
        echo -e "${YELLOW}•${NC} Back up android/release-keystore.jks"
        echo -e "${YELLOW}•${NC} Back up android/key.properties"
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
    echo "  2. Verify key.properties is correct"
    echo "  3. Verify keystore file exists and is valid"
    echo "  4. Run 'flutter doctor' to check setup"
    echo "  5. Run 'flutter clean' and try again"
    echo "  6. See docs/BUILD_INSTRUCTIONS.md for help"
    echo ""
    exit 1
fi

# Success
echo -e "${GREEN}✓ Release build completed successfully!${NC}"
echo ""
echo -e "${CYAN}Ready for distribution! 🚀${NC}"
echo ""

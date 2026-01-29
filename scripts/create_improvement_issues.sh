#!/bin/bash

# Script to create GitHub issues for improvements backlog
# Usage: ./scripts/create_improvement_issues.sh [--dry-run]
# Requires: gh CLI installed and authenticated

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
DRY_RUN=false
REPO=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            exit 1
            ;;
    esac
done

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${RED}Error: GitHub CLI (gh) is not installed${NC}"
    echo "Install from: https://cli.github.com/"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    echo -e "${RED}Error: Not authenticated with GitHub CLI${NC}"
    echo "Run: gh auth login"
    exit 1
fi

# Get repository info
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null || echo "")
if [ -z "$REPO" ]; then
    echo -e "${RED}Error: Not in a GitHub repository or repository not found${NC}"
    exit 1
fi

echo -e "${BLUE}=== Android Gan Sipur - Improvements Backlog Issue Creation ===${NC}"
echo -e "${BLUE}Repository: ${REPO}${NC}"
if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}DRY RUN MODE - No issues will be created${NC}"
fi
echo ""

# Function to create issue
create_issue() {
    local title="$1"
    local body="$2"
    local labels="$3"
    local milestone="$4"
    local priority="$5"
    
    # Add priority to labels
    local all_labels="${labels},${priority}"
    
    if [ "$DRY_RUN" = true ]; then
        echo -e "${YELLOW}[DRY RUN] Would create issue:${NC}"
        echo "  Title: $title"
        echo "  Labels: $all_labels"
        echo "  Milestone: $milestone"
        echo ""
    else
        echo -e "${GREEN}Creating issue:${NC} $title"
        
        # Create issue with milestone if it exists, otherwise just labels
        if gh api "repos/${REPO}/milestones" --jq ".[] | select(.title==\"${milestone}\") | .number" &> /dev/null; then
            gh issue create \
                --title "$title" \
                --body "$body" \
                --label "$all_labels" \
                --milestone "$milestone" || echo -e "${RED}Failed to create issue (milestone may not exist)${NC}"
        else
            gh issue create \
                --title "$title" \
                --body "$body" \
                --label "$all_labels" || echo -e "${RED}Failed to create issue${NC}"
        fi
        
        echo ""
    fi
}

# Create milestones first
echo -e "${BLUE}Creating milestones...${NC}"

if [ "$DRY_RUN" = false ]; then
    gh api "repos/${REPO}/milestones" -f title="v1.0-Hotfix" -f description="Critical fixes for production readiness" -f due_on="2024-12-31T23:59:59Z" 2>/dev/null || echo "Milestone v1.0-Hotfix may already exist"
    gh api "repos/${REPO}/milestones" -f title="v1.1" -f description="Security and performance improvements" -f due_on="2025-01-31T23:59:59Z" 2>/dev/null || echo "Milestone v1.1 may already exist"
    gh api "repos/${REPO}/milestones" -f title="v2.0" -f description="Quality and polish features" -f due_on="2025-03-31T23:59:59Z" 2>/dev/null || echo "Milestone v2.0 may already exist"
fi

echo ""

# ==================== v1.0-Hotfix Issues ====================

echo -e "${BLUE}=== Creating v1.0-Hotfix Issues ===${NC}"

# Issue #1: Application ID Mismatch
create_issue \
    "Fix Android Application ID Mismatch" \
    "## Problem
Current Android configuration has inconsistent application identifiers:
- \`namespace\` = \"com.example.android_gan_sipur\"
- \`applicationId\` not explicitly set

This can cause:
- Build failures
- APK conflicts during deployment
- Issues with app updates

## Solution
Explicitly set both to consistent value: \`com.gansipur.android\`

## Files to Change
- \`android/app/build.gradle\`

## Implementation
\`\`\`gradle
android {
    namespace = \"com.gansipur.android\"
    defaultConfig {
        applicationId = \"com.gansipur.android\"
        // ... other config
    }
}
\`\`\`

## Acceptance Criteria
- [ ] namespace and applicationId match
- [ ] App builds successfully
- [ ] No package conflicts
- [ ] Update any documentation referencing old package name

## Effort
1 hour

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #1" \
    "bug,technical-debt" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #2: Color API
create_issue \
    "Fix Incompatible Color API Usage" \
    "## Problem
\`location_screen.dart\` uses \`Color.withValues()\` which doesn't exist in Flutter 3.10.7:
- Line 101: \`baseColor.withValues(alpha: 0.5)\`
- Line 105: \`baseColor.withValues(alpha: 0.3)\`

This causes runtime crashes when manipulating colors.

## Solution
Replace with compatible API:
- Use \`Color.withOpacity(0.5)\` instead
- Or upgrade Flutter SDK to 3.16.0+

## Files to Change
- \`lib/screens/location_screen.dart\`

## Implementation
\`\`\`dart
// Replace
baseColor.withValues(alpha: 0.5)
// With
baseColor.withOpacity(0.5)
\`\`\`

## Acceptance Criteria
- [ ] No Color API errors
- [ ] App runs without crashes
- [ ] Color opacity works correctly
- [ ] Test on multiple devices

## Effort
2 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #2
- Flutter Color API docs" \
    "bug" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #3: Debug Signing
create_issue \
    "Remove Debug Signing from Release Builds" \
    "## Problem
🚨 **CRITICAL SECURITY ISSUE** 🚨

Release builds are currently using debug.keystore:
- Debug key is publicly known
- Anyone can sign \"updates\" to the app
- App will be rejected by app stores
- Violates security best practices

## Risks
- Malicious app updates
- Man-in-the-middle attacks
- Stolen user data
- App store rejection

## Solution
1. Generate proper release keystore
2. Store credentials securely (CI/CD secrets, never in repo)
3. Configure signing in build.gradle
4. Document signing process

## Files to Change
- \`android/app/build.gradle\`
- \`.gitignore\` (ensure keystore not committed)
- \`docs/SIGNING.md\` (new documentation)

## Implementation Steps
1. Generate keystore:
\`\`\`bash
keytool -genkey -v -keystore release.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias release
\`\`\`

2. Configure signing:
\`\`\`gradle
android {
    signingConfigs {
        release {
            storeFile file(System.getenv('RELEASE_KEYSTORE_PATH') ?: 'release.keystore')
            storePassword System.getenv('RELEASE_KEYSTORE_PASSWORD')
            keyAlias System.getenv('RELEASE_KEY_ALIAS')
            keyPassword System.getenv('RELEASE_KEY_PASSWORD')
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
\`\`\`

## Acceptance Criteria
- [ ] Release builds use proper signing
- [ ] Debug builds still use debug key
- [ ] Keystore not in repository
- [ ] Signing process documented
- [ ] CI/CD configured with secrets

## Effort
4 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #3
- See \`docs/SECURITY_REVIEW.md\`
- Android signing docs: https://developer.android.com/studio/publish/app-signing" \
    "security,bug" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #4: State Management
create_issue \
    "Implement State Management with Provider" \
    "## Problem
No state management system currently implemented. This blocks:
- User authentication state
- Shopping cart management
- User preferences
- App-wide data sharing

Without this, the app cannot function properly.

## Solution
Implement Provider package for state management.

## Files to Change
- \`pubspec.yaml\` (add dependency)
- \`lib/main.dart\` (wrap with providers)
- \`lib/providers/\` (new directory with providers)
  - \`auth_provider.dart\`
  - \`cart_provider.dart\`
  - \`user_provider.dart\`

## Implementation
1. Add dependency:
\`\`\`yaml
dependencies:
  provider: ^6.1.1
\`\`\`

2. Create providers:
\`\`\`dart
class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _token;
  
  // ... methods
}
\`\`\`

3. Wrap app:
\`\`\`dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
  ],
  child: MyApp(),
)
\`\`\`

## Acceptance Criteria
- [ ] Provider package added
- [ ] AuthProvider implemented
- [ ] CartProvider implemented
- [ ] UserProvider implemented
- [ ] Main app wrapped with MultiProvider
- [ ] State persists across navigation
- [ ] Example usage documented

## Effort
8 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #4
- Provider package: https://pub.dev/packages/provider" \
    "enhancement,performance" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #5: API Integration
create_issue \
    "Implement Basic API Integration" \
    "## Problem
No API integration exists. App cannot:
- Authenticate users
- Fetch products
- Process orders
- Sync data

## Solution
Implement HTTP client with proper error handling and authentication.

## Dependencies
- Depends on #4 (State Management)
- Depends on #6 (Secure Token Storage)

## Files to Change
- \`pubspec.yaml\` (add dependencies)
- \`lib/services/api_service.dart\` (new)
- \`lib/models/\` (new data models)
- \`lib/utils/api_endpoints.dart\` (new)

## Implementation
1. Add dependencies:
\`\`\`yaml
dependencies:
  http: ^1.1.0
  dio: ^5.4.0
\`\`\`

2. Create API service:
\`\`\`dart
class ApiService {
  final Dio _dio;
  
  Future<Response> login(String email, String password);
  Future<List<Product>> getProducts();
  Future<Order> createOrder(OrderRequest request);
}
\`\`\`

3. Features:
- Request/response interceptors
- Authentication headers
- Error handling
- Retry logic
- Timeout configuration

## Acceptance Criteria
- [ ] HTTP client configured
- [ ] Authentication endpoints work
- [ ] Product fetching works
- [ ] Error handling implemented
- [ ] Loading states handled
- [ ] Network errors caught
- [ ] Integration tests pass

## Effort
12 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #5
- See \`docs/API_REQUIREMENTS.md\`
- Dio package: https://pub.dev/packages/dio" \
    "enhancement,performance" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #6: Secure Token Storage
create_issue \
    "Implement Secure Token Storage" \
    "## Problem
🚨 **SECURITY VULNERABILITY** 🚨

Current plan uses SharedPreferences for auth tokens:
- Not encrypted
- Accessible to other apps (on rooted devices)
- Vulnerable to malware
- Does not meet security standards

## Risks
- Token theft
- Account takeover
- Unauthorized API access
- User data breach

## Solution
Use flutter_secure_storage for encrypted storage:
- Android: Uses KeyStore
- iOS: Uses Keychain
- Encrypted at rest
- Protected by OS security

## Files to Change
- \`pubspec.yaml\` (add dependency)
- \`lib/services/auth_service.dart\` (new)
- \`lib/services/secure_storage.dart\` (new)

## Implementation
1. Add dependency:
\`\`\`yaml
dependencies:
  flutter_secure_storage: ^9.0.0
\`\`\`

2. Create secure storage service:
\`\`\`dart
class SecureStorage {
  final _storage = FlutterSecureStorage();
  
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
}
\`\`\`

## Acceptance Criteria
- [ ] flutter_secure_storage added
- [ ] Token storage implemented
- [ ] Token retrieval works
- [ ] Token deletion works
- [ ] Migration from SharedPreferences (if any)
- [ ] Works on Android & iOS
- [ ] Security tested

## Effort
4 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #6
- See \`docs/SECURITY_REVIEW.md\`
- Package: https://pub.dev/packages/flutter_secure_storage" \
    "security,enhancement" \
    "v1.0-Hotfix" \
    "P0-Critical"

# Issue #7: Offline Support
create_issue \
    "Add Basic Offline Support" \
    "## Problem
No offline handling:
- App crashes without network
- No cached data
- Poor user experience
- Cannot view previously loaded content

## Solution
Implement basic offline support:
- Network connectivity detection
- Cache last known data
- Graceful offline mode
- Queue actions for later

## Files to Change
- \`pubspec.yaml\` (add dependency)
- \`lib/services/cache_service.dart\` (new)
- \`lib/utils/network_utils.dart\` (new)
- \`lib/widgets/offline_banner.dart\` (new)

## Implementation
1. Add dependency:
\`\`\`yaml
dependencies:
  connectivity_plus: ^5.0.0
\`\`\`

2. Create network utils:
\`\`\`dart
class NetworkUtils {
  Stream<bool> get isOnline;
  Future<bool> checkConnection();
}
\`\`\`

3. Features:
- Detect network changes
- Show offline banner
- Cache API responses
- Load from cache when offline

## Acceptance Criteria
- [ ] Network status detection works
- [ ] Offline banner displays
- [ ] Previously loaded data accessible
- [ ] Graceful degradation
- [ ] User notified when offline
- [ ] Actions queued for when online

## Effort
8 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #7
- Package: https://pub.dev/packages/connectivity_plus" \
    "enhancement,performance" \
    "v1.0-Hotfix" \
    "P0-Critical"

# ==================== v1.1 Issues ====================

echo -e "${BLUE}=== Creating v1.1 Issues ===${NC}"

# Issue #8: ProGuard/R8
create_issue \
    "Implement ProGuard/R8 Code Obfuscation" \
    "## Problem
No code obfuscation enabled:
- Easy to decompile APK
- Business logic exposed
- API endpoints visible
- Intellectual property at risk

## Risks
- Competitors can steal features
- Hackers can find vulnerabilities
- Reverse engineering simple
- Trade secrets exposed

## Solution
Enable R8 obfuscation with custom rules.

## Files to Change
- \`android/app/build.gradle\`
- \`android/app/proguard-rules.pro\` (new)

## Implementation
1. Enable in build.gradle:
\`\`\`gradle
buildTypes {
    release {
        minifyEnabled true
        shrinkResources true
        proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
}
\`\`\`

2. Create proguard-rules.pro:
\`\`\`
-keep class com.gansipur.android.models.** { *; }
-keep class com.gansipur.android.services.** { *; }
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
\`\`\`

## Acceptance Criteria
- [ ] R8 obfuscation enabled
- [ ] App builds successfully
- [ ] App runs without crashes
- [ ] Mapping file generated
- [ ] Firebase Crashlytics can deobfuscate
- [ ] Critical classes preserved

## Effort
6 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #8
- See \`docs/SECURITY_REVIEW.md\`
- Android docs: https://developer.android.com/studio/build/shrink-code" \
    "security,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #9: Backup Configuration
create_issue \
    "Configure Android Backup Rules" \
    "## Problem
Default backup includes all app data:
- Auth tokens backed up to cloud
- Sensitive data in Google Drive
- Credentials exposed
- Violates privacy regulations

## Risks
- Token theft from cloud backups
- Privacy violations (GDPR)
- Credential leakage
- User trust issues

## Solution
Configure selective backup, exclude sensitive data.

## Files to Change
- \`android/app/src/main/AndroidManifest.xml\`
- \`android/app/src/main/res/xml/backup_rules.xml\` (new)
- \`android/app/src/main/res/xml/data_extraction_rules.xml\` (new)

## Implementation
1. Create backup_rules.xml:
\`\`\`xml
<full-backup-content>
    <exclude domain=\"sharedpref\" path=\"auth_prefs.xml\" />
    <exclude domain=\"sharedpref\" path=\"secure_storage\" />
    <exclude domain=\"database\" path=\"auth.db\" />
</full-backup-content>
\`\`\`

2. Update AndroidManifest.xml:
\`\`\`xml
<application
    android:fullBackupContent=\"@xml/backup_rules\"
    android:dataExtractionRules=\"@xml/data_extraction_rules\">
\`\`\`

## Acceptance Criteria
- [ ] Backup rules configured
- [ ] Sensitive data excluded
- [ ] Non-sensitive data backed up
- [ ] Works on Android 12+
- [ ] Tested backup/restore

## Effort
3 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #9
- Android docs: https://developer.android.com/guide/topics/data/autobackup" \
    "security,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #10: Network Security Config
create_issue \
    "Implement Network Security Configuration" \
    "## Problem
No network security configuration:
- Vulnerable to MITM attacks
- No certificate pinning
- Cleartext traffic allowed
- No SSL/TLS enforcement

## Risks
- Man-in-the-middle attacks
- Data interception
- Token theft
- API impersonation

## Solution
Implement network_security_config.xml with:
- HTTPS enforcement
- Certificate pinning
- Cleartext traffic disabled
- Custom CA certificates (if needed)

## Files to Change
- \`android/app/src/main/AndroidManifest.xml\`
- \`android/app/src/main/res/xml/network_security_config.xml\` (new)

## Implementation
1. Create network_security_config.xml:
\`\`\`xml
<network-security-config>
    <domain-config cleartextTrafficPermitted=\"false\">
        <domain includeSubdomains=\"true\">api.gansipur.com</domain>
        <pin-set expiration=\"2025-12-31\">
            <pin digest=\"SHA-256\">base64-encoded-cert-pin</pin>
        </pin-set>
    </domain-config>
</network-security-config>
\`\`\`

2. Update AndroidManifest.xml:
\`\`\`xml
<application
    android:networkSecurityConfig=\"@xml/network_security_config\">
\`\`\`

## Acceptance Criteria
- [ ] HTTPS enforced
- [ ] Certificate pinning works
- [ ] Cleartext blocked
- [ ] API calls succeed
- [ ] Pin expiration handling
- [ ] Security tested

## Effort
4 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #10
- Android docs: https://developer.android.com/training/articles/security-config" \
    "security,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #11: Lazy Loading
create_issue \
    "Implement Lazy Loading Navigation" \
    "## Problem
All screens loaded on startup:
- Slow app startup (cold start)
- High memory usage
- Unnecessary initialization
- Poor performance on low-end devices

Current code loads all screens in items list immediately.

## Solution
Implement lazy loading with proper routing:
- Load screens on-demand
- Use named routes
- Implement route factory
- Defer initialization

## Files to Change
- \`lib/main.dart\`
- \`lib/routes/app_routes.dart\` (new)
- \`lib/routes/route_names.dart\` (new)

## Implementation
1. Define routes:
\`\`\`dart
class AppRoutes {
  static Map<String, WidgetBuilder> get routes => {
    '/': (context) => HomeScreen(),
    '/categories': (context) => CategoriesScreen(),
    // ... lazy loaded
  };
}
\`\`\`

2. Update navigation:
\`\`\`dart
Navigator.pushNamed(context, '/categories');
\`\`\`

## Acceptance Criteria
- [ ] Screens loaded on-demand
- [ ] Cold start time reduced
- [ ] Memory usage improved
- [ ] Navigation still works
- [ ] Deep linking supported
- [ ] Performance measured

## Effort
6 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #11
- Flutter navigation: https://docs.flutter.dev/cookbook/navigation/named-routes" \
    "performance,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #12: Caching Strategy
create_issue \
    "Implement Comprehensive Caching Strategy" \
    "## Problem
No caching implemented:
- Repeated API calls
- Slow data loading
- High data usage
- Poor offline experience
- Unnecessary server load

## Solution
Multi-layer caching:
1. Memory cache (fast, temporary)
2. Disk cache (persistent)
3. HTTP cache (API responses)

## Dependencies
- Depends on #5 (API Integration)

## Files to Change
- \`pubspec.yaml\` (add dependencies)
- \`lib/services/cache_service.dart\`
- \`lib/utils/cache_manager.dart\` (new)
- \`lib/models/cache_policy.dart\` (new)

## Implementation
1. Add dependencies:
\`\`\`yaml
dependencies:
  hive: ^2.2.3
  hive_flutter: ^1.1.0
\`\`\`

2. Create cache service:
\`\`\`dart
class CacheService {
  Future<T?> get<T>(String key);
  Future<void> set<T>(String key, T value, {Duration? ttl});
  Future<void> invalidate(String key);
}
\`\`\`

3. Features:
- TTL (time-to-live)
- Size limits
- Cache invalidation
- Cache warming
- Compression

## Acceptance Criteria
- [ ] Memory cache working
- [ ] Disk cache working
- [ ] HTTP cache working
- [ ] TTL enforced
- [ ] Size limits respected
- [ ] Performance improved
- [ ] Cache hits measured

## Effort
10 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #12
- Hive: https://pub.dev/packages/hive" \
    "performance,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #13: Image Optimization
create_issue \
    "Optimize Image Loading" \
    "## Problem
No image optimization:
- Slow image loading
- High memory usage
- No placeholders
- No error handling
- No caching

## Solution
Implement cached_network_image with:
- Progressive loading
- Placeholders
- Error widgets
- Automatic caching
- Memory management

## Files to Change
- \`pubspec.yaml\` (add dependency)
- \`lib/widgets/product_card.dart\` (new)
- \`lib/widgets/category_card.dart\` (new)
- \`lib/widgets/cached_image.dart\` (new)

## Implementation
1. Add dependency:
\`\`\`yaml
dependencies:
  cached_network_image: ^3.3.0
\`\`\`

2. Create wrapper widget:
\`\`\`dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
  fadeInDuration: Duration(milliseconds: 300),
)
\`\`\`

## Acceptance Criteria
- [ ] Images cached
- [ ] Placeholders shown
- [ ] Errors handled
- [ ] Smooth loading
- [ ] Memory efficient
- [ ] Works offline (cached)

## Effort
5 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #13
- Package: https://pub.dev/packages/cached_network_image" \
    "performance,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #14: RepaintBoundary
create_issue \
    "Add RepaintBoundary for Complex Widgets" \
    "## Problem
Complex widgets repaint unnecessarily:
- Entire screen repaints
- Jank and stuttering
- Poor scrolling performance
- Battery drain

## Solution
Wrap complex static widgets with RepaintBoundary:
- Isolate repaints
- Improve performance
- Reduce GPU usage

## Files to Change
- \`lib/screens/home_screen.dart\`
- \`lib/screens/categories_screen.dart\`
- \`lib/screens/deals_screen.dart\`
- \`lib/widgets/product_card.dart\`

## Implementation
\`\`\`dart
RepaintBoundary(
  child: ComplexWidget(),
)
\`\`\`

Target widgets:
- Product cards
- Category cards
- Static headers
- Complex decorations

## Acceptance Criteria
- [ ] RepaintBoundary added to static widgets
- [ ] No regressions
- [ ] Performance improved
- [ ] Profiled with DevTools
- [ ] Reduced repaint count

## Effort
3 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #14
- Flutter performance: https://docs.flutter.dev/perf/best-practices" \
    "performance,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #15: Gradient Optimization
create_issue \
    "Optimize Gradient and Shadow Usage" \
    "## Problem
Gradients and shadows created on every frame:
- Expensive rendering
- CPU/GPU overhead
- Battery drain
- Reduced frame rate

## Solution
Cache decorations and use const where possible:
- Pre-create BoxDecoration objects
- Use const constructors
- Share decorations
- Reduce shadow layers

## Files to Change
- \`lib/widgets/gradient_card.dart\` (new)
- \`lib/constants/decorations.dart\` (new)
- \`lib/screens/home_screen.dart\`
- \`lib/screens/categories_screen.dart\`

## Implementation
1. Create decoration constants:
\`\`\`dart
class AppDecorations {
  static const gradientCard = BoxDecoration(
    gradient: LinearGradient(...),
    boxShadow: [BoxShadow(...)],
  );
}
\`\`\`

2. Reuse:
\`\`\`dart
Container(decoration: AppDecorations.gradientCard)
\`\`\`

## Acceptance Criteria
- [ ] Decorations cached
- [ ] Const used where possible
- [ ] Performance improved
- [ ] GPU usage reduced
- [ ] 60 FPS maintained

## Effort
4 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #15
- Flutter performance: https://docs.flutter.dev/perf/rendering-performance" \
    "performance,enhancement" \
    "v1.1" \
    "P1-High"

# Issue #16: Error Handling
create_issue \
    "Implement Centralized Error Handling Strategy" \
    "## Problem
No centralized error handling:
- Inconsistent error messages
- Poor user experience
- Difficult debugging
- Crashes not caught
- No error reporting

## Solution
Implement global error handler:
- Catch all errors
- User-friendly messages
- Error logging
- Crash reporting
- Recovery strategies

## Files to Change
- \`lib/utils/error_handler.dart\` (new)
- \`lib/widgets/error_widget.dart\` (new)
- \`lib/main.dart\`
- \`lib/services/api_service.dart\`

## Implementation
1. Global error handler:
\`\`\`dart
FlutterError.onError = (details) {
  ErrorHandler.handleError(details);
};
\`\`\`

2. Error widget:
\`\`\`dart
class AppErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
}
\`\`\`

3. Features:
- Network errors
- API errors
- Validation errors
- System errors
- User-friendly messages

## Acceptance Criteria
- [ ] Global error handler set up
- [ ] Error widget created
- [ ] API errors caught
- [ ] User notified appropriately
- [ ] Errors logged
- [ ] Recovery options provided

## Effort
6 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #16
- Flutter error handling: https://docs.flutter.dev/testing/errors" \
    "enhancement,technical-debt" \
    "v1.1" \
    "P1-High"

# ==================== v2.0 Issues ====================

echo -e "${BLUE}=== Creating v2.0 Issues ===${NC}"

# Issue #17: Memory Optimization
create_issue \
    "Implement Memory Optimization" \
    "## Problem
Memory not properly managed:
- All screens stay in memory
- Resources not disposed
- Memory leaks
- Poor performance on low-end devices

## Solution
- Proper disposal of controllers
- Memory profiling
- Resource management
- Lazy loading

## Files to Change
- All screen widgets
- All controller classes

## Acceptance Criteria
- [ ] Controllers properly disposed
- [ ] No memory leaks
- [ ] Memory usage optimized
- [ ] Profiled with DevTools

## Effort
8 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #17" \
    "performance,enhancement" \
    "v2.0" \
    "P2-Medium"

# Issue #18: Analytics
create_issue \
    "Add Comprehensive Analytics" \
    "## Problem
No analytics tracking:
- No user behavior insights
- Cannot measure success
- No data for decisions

## Solution
Implement Firebase Analytics.

## Files to Change
- \`pubspec.yaml\`
- \`lib/services/analytics_service.dart\` (new)

## Acceptance Criteria
- [ ] Firebase Analytics integrated
- [ ] Key events tracked
- [ ] User properties set
- [ ] Dashboards created

## Effort
8 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #18" \
    "enhancement" \
    "v2.0" \
    "P2-Medium"

# Issue #19: A/B Testing
create_issue \
    "Implement A/B Testing Framework" \
    "## Problem
No way to test features:
- Cannot validate ideas
- No data-driven decisions
- Risk of bad features

## Solution
Firebase Remote Config for feature flags.

## Files to Change
- \`pubspec.yaml\`
- \`lib/services/ab_testing_service.dart\` (new)

## Acceptance Criteria
- [ ] Remote Config integrated
- [ ] Feature flags working
- [ ] A/B tests runnable

## Effort
10 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #19" \
    "enhancement" \
    "v2.0" \
    "P2-Medium"

# Issue #20: Automated Testing
create_issue \
    "Add Automated Testing Suite" \
    "## Problem
No automated tests:
- Manual testing slow
- Regressions common
- Cannot refactor safely

## Solution
Comprehensive test suite:
- Unit tests
- Widget tests
- Integration tests

## Acceptance Criteria
- [ ] 80%+ coverage
- [ ] CI integration
- [ ] Tests pass

## Effort
16 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #20" \
    "technical-debt,enhancement" \
    "v2.0" \
    "P2-Medium"

# Issue #21: Accessibility
create_issue \
    "Implement Accessibility Features" \
    "## Problem
No accessibility support:
- Cannot use screen readers
- Not inclusive
- May violate regulations

## Solution
- Semantic labels
- Screen reader support
- High contrast mode
- Font scaling

## Acceptance Criteria
- [ ] WCAG AA compliant
- [ ] Screen reader tested
- [ ] High contrast works

## Effort
12 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #21" \
    "enhancement,a11y" \
    "v2.0" \
    "P2-Medium"

# Issue #22: Internationalization
create_issue \
    "Add Internationalization (i18n)" \
    "## Problem
Only English supported:
- Cannot serve Hebrew market
- Limited audience
- Poor localization

## Solution
Support Hebrew + English with RTL.

## Files to Change
- \`pubspec.yaml\`
- \`lib/l10n/\` (new)

## Acceptance Criteria
- [ ] Hebrew supported
- [ ] RTL layout works
- [ ] Easy to add languages

## Effort
10 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #22" \
    "enhancement,i18n" \
    "v2.0" \
    "P2-Medium"

# Issue #23: Advanced Animations
create_issue \
    "Implement Advanced Animation Framework" \
    "## Problem
Basic animations only.

## Solution
Sophisticated transitions and micro-interactions.

## Acceptance Criteria
- [ ] Smooth transitions
- [ ] Delightful interactions

## Effort
12 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #23" \
    "enhancement,UX" \
    "v2.0" \
    "P3-Low"

# Issue #24: Developer Tools
create_issue \
    "Add Developer Tools/Debug Mode" \
    "## Problem
Difficult to debug:
- No debug overlay
- Cannot inspect API calls
- No performance metrics

## Solution
Developer tools overlay.

## Acceptance Criteria
- [ ] Debug overlay
- [ ] API inspector
- [ ] Performance metrics

## Effort
8 hours

## References
- See \`docs/IMPROVEMENTS_BACKLOG.md\` Issue #24" \
    "enhancement,developer-experience" \
    "v2.0" \
    "P3-Low"

echo ""
echo -e "${GREEN}=== Summary ===${NC}"
echo "Total issues: 24"
echo "  - v1.0-Hotfix: 7 issues (P0-Critical)"
echo "  - v1.1: 9 issues (P1-High)"
echo "  - v2.0: 8 issues (P2-Medium, P3-Low)"
echo ""
echo -e "${BLUE}Next steps:${NC}"
echo "1. Review created issues on GitHub"
echo "2. Adjust priorities as needed"
echo "3. Assign team members"
echo "4. Start with v1.0-Hotfix milestone"
echo ""
if [ "$DRY_RUN" = true ]; then
    echo -e "${YELLOW}Run without --dry-run to create actual issues${NC}"
fi

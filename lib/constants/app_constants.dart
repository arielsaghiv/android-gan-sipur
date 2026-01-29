class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://gansipur.foodbox.co.il';
  static const String apiBaseUrl = '$baseUrl/api';
  static const String shopUrl = '$baseUrl/shop';
  
  // API Endpoints
  static const String menuEndpoint = '/menu';
  static const String categoriesEndpoint = '/categories';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String ordersEndpoint = '/orders';
  static const String userProfileEndpoint = '/user/profile';
  
  // App Configuration
  static const String appName = 'Gan Sipur';
  static const String appVersion = '1.0.0';
  static const int defaultPageSize = 20;
  static const int cacheTimeout = 3600; // 1 hour in seconds
  
  // Local Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userIdKey = 'user_id';
  static const String userDataKey = 'user_data';
  static const String cartDataKey = 'cart_data';
  static const String favoritesKey = 'favorites';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  
  // Network Configuration
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 128;
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  static const String phoneRegex = r'^0[2-9]\d{7,8}$';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultRadius = 8.0;
  static const double defaultElevation = 2.0;
  
  // Assets (placeholder for future use)
  static const String logoPath = 'assets/images/logo.png';
  static const String placeholderImage = 'assets/images/placeholder.png';
}

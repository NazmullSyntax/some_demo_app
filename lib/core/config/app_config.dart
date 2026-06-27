// lib/core/config/app_config.dart
class AppConfig {
  static const String appName = 'DeshExplorer';
  static const String appVersion = '1.0.0';
  static const String apiBaseUrl = 'https://api.deshexplorer.com';
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String destinationsCollection = 'destinations';
  static const String hotelsCollection = 'hotels';
  static const String tripsCollection = 'trips';
  static const String reviewsCollection = 'reviews';
  static const String favoritesCollection = 'favorites';
  static const String travelDiaryCollection = 'travel_diary';
  
  // Shared Preferences Keys
  static const String prefThemeMode = 'theme_mode';
  static const String prefLanguage = 'language';
  static const String prefIsLoggedIn = 'is_logged_in';
  static const String prefUserData = 'user_data';
}
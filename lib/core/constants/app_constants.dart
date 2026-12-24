// lib/core/constants/app_constants.dart
// App-wide constants used across the SkyStyle application.

class AppConstants {
  AppConstants._();

  // ---------------------------------------------------------------------------
  // API
  // ---------------------------------------------------------------------------

  /// Base URL for the Open-Meteo weather API.
  static const String kWeatherApiBaseUrl = 'https://api.open-meteo.com/v1';

  // ---------------------------------------------------------------------------
  // Firestore collection names
  // ---------------------------------------------------------------------------

  static const String kFirestoreUsers = 'users';
  static const String kFirestoreWardrobeItems = 'wardrobe_items';
  static const String kFirestoreOutfits = 'outfits';
  static const String kFirestoreSavedOutfits = 'saved_outfits';
  static const String kFirestorePreferences = 'style_preferences';

  // ---------------------------------------------------------------------------
  // Firebase Storage paths
  // ---------------------------------------------------------------------------

  static const String kStorageWardrobe = 'wardrobe_images';
  static const String kStorageProfiles = 'profile_images';

  // ---------------------------------------------------------------------------
  // Pagination
  // ---------------------------------------------------------------------------

  static const int kPageSize = 20;

  // ---------------------------------------------------------------------------
  // HTTP timeouts
  // ---------------------------------------------------------------------------

  static const Duration kConnectTimeout = Duration(seconds: 30);
  static const Duration kReceiveTimeout = Duration(seconds: 30);

  // ---------------------------------------------------------------------------
  // Retry policy
  // ---------------------------------------------------------------------------

  static const int kMaxRetries = 3;
  static const Duration kRetryBaseDelay = Duration(seconds: 1);

  // ---------------------------------------------------------------------------
  // Image constraints
  // ---------------------------------------------------------------------------

  static const int kImageTargetWidth = 800;
  static const int kImageTargetHeight = 800;
  static const int kImageQuality = 80;

  static const int kThumbnailWidth = 200;
  static const int kThumbnailHeight = 200;
  static const int kThumbnailQuality = 60;

  static const double kMaxImageSizeMB = 10.0;

  // ---------------------------------------------------------------------------
  // Shared preferences keys
  // ---------------------------------------------------------------------------

  static const String kPrefOnboardingComplete = 'onboarding_complete';
  static const String kPrefSelectedTheme = 'selected_theme';
  static const String kPrefLastWeatherFetch = 'last_weather_fetch';

  // ---------------------------------------------------------------------------
  // Animation durations
  // ---------------------------------------------------------------------------

  static const Duration kAnimationFast = Duration(milliseconds: 200);
  static const Duration kAnimationNormal = Duration(milliseconds: 350);
  static const Duration kAnimationSlow = Duration(milliseconds: 600);
}

// lib/core/constants/app_strings.dart
// All user-facing strings centralised for easy localisation later.

class AppStrings {
  AppStrings._();

  // ---------------------------------------------------------------------------
  // App name
  // ---------------------------------------------------------------------------

  static const String appName = 'SkyStyle';
  static const String appTagline = 'AI Assisted Wardrobe Planner';

  // ---------------------------------------------------------------------------
  // Onboarding
  // ---------------------------------------------------------------------------

  static const String onboarding1Title = 'Welcome to SkyStyle';
  static const String onboarding1Body =
      'Your personal AI stylist that blends your wardrobe with the weather to create perfect daily outfits.';

  static const String onboarding2Title = 'Build Your Digital Wardrobe';
  static const String onboarding2Body =
      'Photograph your clothes, tag them with colours and occasions, and let SkyStyle keep everything organised.';

  static const String onboarding3Title = 'Dress for the Weather';
  static const String onboarding3Body =
      'SkyStyle checks the forecast every morning and suggests outfits that keep you stylish and comfortable all day.';

  static const String onboarding4Title = 'AI Style Suggestions';
  static const String onboarding4Body =
      'Our AI learns your taste over time, curating outfit combinations you will love — before you even open your wardrobe.';

  // ---------------------------------------------------------------------------
  // Auth
  // ---------------------------------------------------------------------------

  static const String signIn = 'Sign In';
  static const String signUp = 'Create Account';
  static const String signOut = 'Sign Out';
  static const String emailLabel = 'Email';
  static const String emailHint = 'you@example.com';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Min. 8 characters';
  static const String confirmPasswordLabel = 'Confirm Password';
  static const String forgotPassword = 'Forgot password?';
  static const String resetPassword = 'Reset Password';
  static const String resetPasswordSent =
      'A password reset link has been sent to your email.';
  static const String alreadyHaveAccount = 'Already have an account? Sign in';
  static const String noAccount = "Don't have an account? Sign up";
  static const String continueWithGoogle = 'Continue with Google';
  static const String orDivider = 'or';

  // ---------------------------------------------------------------------------
  // Button labels
  // ---------------------------------------------------------------------------

  static const String continueLabel = 'Continue';
  static const String getStarted = 'Get Started';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String done = 'Done';
  static const String skip = 'Skip';
  static const String retry = 'Retry';
  static const String confirm = 'Confirm';
  static const String close = 'Close';
  static const String upload = 'Upload';
  static const String takePicture = 'Take Picture';
  static const String chooseFromGallery = 'Choose from Gallery';
  static const String removePhoto = 'Remove Photo';
  static const String viewAll = 'View All';
  static const String seeMore = 'See More';

  // ---------------------------------------------------------------------------
  // Navigation / section headers
  // ---------------------------------------------------------------------------

  static const String navHome = 'Home';
  static const String navWardrobe = 'Wardrobe';
  static const String navOutfits = 'Outfits';
  static const String navProfile = 'Profile';

  static const String sectionTodayOutfit = "Today's Outfit";
  static const String sectionWeather = 'Weather';
  static const String sectionMyWardrobe = 'My Wardrobe';
  static const String sectionSavedOutfits = 'Saved Outfits';
  static const String sectionSuggestions = 'AI Suggestions';
  static const String sectionRecentlyWorn = 'Recently Worn';
  static const String sectionStylePreferences = 'Style Preferences';
  static const String sectionAccount = 'Account';

  // ---------------------------------------------------------------------------
  // Wardrobe
  // ---------------------------------------------------------------------------

  static const String addItem = 'Add Item';
  static const String editItem = 'Edit Item';
  static const String deleteItem = 'Delete Item';
  static const String itemName = 'Item Name';
  static const String itemCategory = 'Category';
  static const String itemColor = 'Colour';
  static const String itemBrand = 'Brand (optional)';
  static const String itemOccasion = 'Occasion';
  static const String itemSeason = 'Season';
  static const String itemNotes = 'Notes (optional)';
  static const String wardrobeEmpty = 'Your wardrobe is empty.';
  static const String wardrobeEmptySubtitle =
      'Start adding your clothes to get personalised outfit suggestions.';
  static const String filterAll = 'All';
  static const String filterTops = 'Tops';
  static const String filterBottoms = 'Bottoms';
  static const String filterDresses = 'Dresses';
  static const String filterOuterwear = 'Outerwear';
  static const String filterFootwear = 'Footwear';
  static const String filterAccessories = 'Accessories';

  // ---------------------------------------------------------------------------
  // Outfits
  // ---------------------------------------------------------------------------

  static const String createOutfit = 'Create Outfit';
  static const String saveOutfit = 'Save Outfit';
  static const String outfitsEmpty = 'No saved outfits yet.';
  static const String outfitsEmptySubtitle =
      'Save AI-suggested outfits or create your own combinations.';
  static const String generateOutfit = 'Generate Outfit';
  static const String regenerate = 'Regenerate';
  static const String wearToday = 'Wear Today';
  static const String markAsWorn = 'Mark as Worn';

  // ---------------------------------------------------------------------------
  // Weather
  // ---------------------------------------------------------------------------

  static const String weatherFetching = 'Fetching weather…';
  static const String weatherUnavailable = 'Weather unavailable';
  static const String weatherPermissionDenied =
      'Location access is required to show local weather.';
  static const String feelsLike = 'Feels like';
  static const String humidity = 'Humidity';
  static const String windSpeed = 'Wind';

  // ---------------------------------------------------------------------------
  // Profile
  // ---------------------------------------------------------------------------

  static const String editProfile = 'Edit Profile';
  static const String displayName = 'Display Name';
  static const String profilePhoto = 'Profile Photo';
  static const String stylePreferences = 'Style Preferences';
  static const String notifications = 'Notifications';
  static const String darkMode = 'Dark Mode';
  static const String privacyPolicy = 'Privacy Policy';
  static const String termsOfService = 'Terms of Service';
  static const String deleteAccount = 'Delete Account';
  static const String deleteAccountConfirm =
      'Are you sure you want to permanently delete your account? This action cannot be undone.';

  // ---------------------------------------------------------------------------
  // Validation messages
  // ---------------------------------------------------------------------------

  static const String validationEmailRequired = 'Email is required.';
  static const String validationEmailInvalid = 'Please enter a valid email address.';
  static const String validationPasswordRequired = 'Password is required.';
  static const String validationPasswordTooShort =
      'Password must be at least 8 characters.';
  static const String validationPasswordNoUppercase =
      'Password must contain at least one uppercase letter.';
  static const String validationPasswordNoDigit =
      'Password must contain at least one digit.';
  static const String validationPasswordsDoNotMatch = 'Passwords do not match.';
  static const String validationNameRequired = 'Name is required.';
  static const String validationFieldRequired = 'This field is required.';
  static const String validationImageTooLarge =
      'Image exceeds the maximum allowed size of 10 MB.';

  // ---------------------------------------------------------------------------
  // Error messages
  // ---------------------------------------------------------------------------

  static const String errorGeneric =
      'Something went wrong. Please try again.';
  static const String errorNetwork =
      'No internet connection. Please check your network settings.';
  static const String errorNetworkTimeout =
      'The request timed out. Please try again.';
  static const String errorServerUnreachable =
      'Unable to reach the server. Please try again later.';
  static const String errorAuthInvalidCredentials =
      'Invalid email or password.';
  static const String errorAuthEmailInUse =
      'An account with this email already exists.';
  static const String errorAuthWeakPassword =
      'Please choose a stronger password.';
  static const String errorAuthUserNotFound =
      'No account found with this email.';
  static const String errorAuthSessionExpired =
      'Your session has expired. Please sign in again.';
  static const String errorFirestore =
      'Failed to sync data. Please try again.';
  static const String errorStorage =
      'Failed to upload image. Please try again.';
  static const String errorLocation =
      'Unable to determine your location. Please enable location services.';
  static const String errorWeather =
      'Could not fetch weather data. Please try again.';
  static const String errorPermissionDenied =
      'Permission denied. Please grant the required permission in Settings.';
  static const String errorImagePickFailed =
      'Could not load the selected image. Please try another.';

  // ---------------------------------------------------------------------------
  // Success / info messages
  // ---------------------------------------------------------------------------

  static const String successProfileUpdated = 'Profile updated successfully.';
  static const String successItemAdded = 'Item added to your wardrobe.';
  static const String successItemDeleted = 'Item removed from your wardrobe.';
  static const String successOutfitSaved = 'Outfit saved.';
  static const String successOutfitDeleted = 'Outfit deleted.';
  static const String successSignOut = 'You have been signed out.';

  // ---------------------------------------------------------------------------
  // Loading / placeholders
  // ---------------------------------------------------------------------------

  static const String loading = 'Loading…';
  static const String generatingOutfit = 'Generating your outfit…';
  static const String analyzingWardrobe = 'Analysing your wardrobe…';
  static const String uploadingImage = 'Uploading image…';
  static const String savingChanges = 'Saving changes…';
}

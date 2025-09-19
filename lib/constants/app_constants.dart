class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://hp-api.onrender.com/api';
  static const String charactersEndpoint = '/characters';
  static const String spellsEndpoint = '/spells';
  static const String housesEndpoint = '/houses';
  static const String potionsEndpoint = '/potions';

  // App Configuration
  static const String appName = 'Harry Potter Magic';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String favoritesKey = 'favorites';
  static const String themeKey = 'theme_mode';
  static const String lastSyncKey = 'last_sync';

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  static const double cardElevation = 4.0;

  // Grid Configuration
  static const int charactersPerRow = 2;
  static const int spellsPerRow = 1;
  static const int housesPerRow = 2;
  static const int potionsPerRow = 1;

  // Image Configuration
  static const String defaultCharacterImage =
      'assets/images/default_character.png';
  static const String defaultSpellImage = 'assets/images/default_spell.png';
  static const String defaultHouseImage = 'assets/images/default_house.png';
  static const String defaultPotionImage = 'assets/images/default_potion.png';

  // House Colors (for theming)
  static const Map<String, int> houseColors = {
    'Gryffindor': 0xFFD3A625, // Gold
    'Slytherin': 0xFF2F5233, // Green
    'Ravenclaw': 0xFF0E4B99, // Blue
    'Hufflepuff': 0xFFECB939, // Yellow
  };

  // Error Messages
  static const String networkErrorMessage =
      'No internet connection. Please check your network.';
  static const String serverErrorMessage =
      'Server error. Please try again later.';
  static const String unknownErrorMessage =
      'Something went wrong. Please try again.';
  static const String noDataMessage = 'No data available.';

  // Success Messages
  static const String favoriteAddedMessage = 'Added to favorites';
  static const String favoriteRemovedMessage = 'Removed from favorites';
  static const String syncSuccessMessage = 'Data synced successfully';
}

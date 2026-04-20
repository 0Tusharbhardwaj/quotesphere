import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Favorites
  static List<String> getFavorites() {
    return _prefs.getStringList('favorites') ?? [];
  }

  static Future<void> saveFavorites(List<String> favIds) async {
    await _prefs.setStringList('favorites', favIds);
  }

  // Recently Viewed
  static List<String> getRecentlyViewed() {
    return _prefs.getStringList('recently_viewed') ?? [];
  }

  static Future<void> saveRecentlyViewed(List<String> recentIds) async {
    await _prefs.setStringList('recently_viewed', recentIds);
  }

  // Theme preference
  static bool getIsDarkMode() {
    return _prefs.getBool('isDarkMode') ?? true; // Default to dark mode
  }

  static Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool('isDarkMode', isDark);
  }

  // Theme color hex
  static int getThemeColorHex() {
    return _prefs.getInt('themeColorHex') ?? 0xFF4F46E5; // Default primary indigo
  }

  static Future<void> setThemeColorHex(int hexStr) async {
    await _prefs.setInt('themeColorHex', hexStr);
  }

  // Font Size scalar
  static double getFontSizeFactor() {
    return _prefs.getDouble('fontSizeFactor') ?? 1.0;
  }
  
  static Future<void> setFontSizeFactor(double factor) async {
    await _prefs.setDouble('fontSizeFactor', factor);
  }
}

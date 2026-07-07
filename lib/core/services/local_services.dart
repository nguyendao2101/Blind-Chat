import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class LocalServices {
  late final SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token
  String? getAccessToken() => _prefs.getString(AppConstants.accessTokenKey);
  Future<bool> setAccessToken(String token) => _prefs.setString(AppConstants.accessTokenKey, token);

  String? getRefreshToken() => _prefs.getString(AppConstants.refreshTokenKey);
  Future<bool> setRefreshToken(String token) => _prefs.setString(AppConstants.refreshTokenKey, token);

  Future<bool> clearTokens() async {
    await _prefs.remove(AppConstants.accessTokenKey);
    await _prefs.remove(AppConstants.refreshTokenKey);
    return true;
  }

  // Theme
  bool isDarkMode() => _prefs.getBool(AppConstants.themeKey) ?? false;
  Future<bool> setDarkMode(bool value) => _prefs.setBool(AppConstants.themeKey, value);

  // First Launch
  bool isFirstLaunch() => _prefs.getBool(AppConstants.isFirstLaunchKey) ?? true;
  Future<bool> setFirstLaunch(bool value) => _prefs.setBool(AppConstants.isFirstLaunchKey, value);

  // Generic
  Future<bool> setString(String key, String value) => _prefs.setString(key, value);
  String? getString(String key) => _prefs.getString(key);
  Future<bool> remove(String key) => _prefs.remove(key);
  Future<bool> clear() => _prefs.clear();
}

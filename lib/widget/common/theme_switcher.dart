import 'package:flutter/material.dart';
import '../../core/di/service_locator.dart';
import '../../core/services/local_services.dart';

class ThemeSwitcher extends ChangeNotifier {
  bool _isDarkMode;

  ThemeSwitcher() : _isDarkMode = getIt<LocalServices>().isDarkMode();

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await getIt<LocalServices>().setDarkMode(_isDarkMode);
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    await getIt<LocalServices>().setDarkMode(value);
    notifyListeners();
  }
}

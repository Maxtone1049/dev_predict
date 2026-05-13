import 'package:betspae/Core/CoreFolder/Manager/shared_preferences.dart';
import 'package:betspae/Core/Theme/theme_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ThemeViewModel extends BaseViewModel {
  static const String _themeKey = 'app_theme_mode';

  late SharedPreferencesService _prefs;
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> initialize(SharedPreferencesService prefs) async {
    _prefs = prefs;
    await _loadTheme();
  }

  Future<void> _loadTheme() async {
    final savedTheme = _prefs.sharedPreferences?.getString(_themeKey) ?? 'system';
    _themeMode = _stringToThemeMode(savedTheme);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
    } else if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.system;
    } else {
      _themeMode = ThemeMode.light;
    }
    await _prefs.sharedPreferences?.setString(_themeKey, _themeModeToString(_themeMode));
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs.sharedPreferences?.setString(_themeKey, _themeModeToString(mode));
    notifyListeners();
  }

  ThemeData getTheme(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    final isDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system && brightness == Brightness.dark);
    return isDark ? ThemeService.darkTheme() : ThemeService.lightTheme();
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  ThemeMode _stringToThemeMode(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}

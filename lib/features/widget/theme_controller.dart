import 'package:flutter/material.dart';
import 'package:hlsflow/preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;

  static const String _themeKey = 'theme_mode';

  bool _isLoaded = false;
  bool get isLoaded => _isLoaded;

  ThemeController() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    await appPrefs.init(); // ✅ ensure prefs ready
    final saved = appPrefs.getString(_themeKey);
    if (saved != null) {
      if (saved.contains('dark')) {
        _mode = ThemeMode.dark;
      } else if (saved.contains('light')) {
        _mode = ThemeMode.light;
      } else {
        _mode = ThemeMode.system;
      }
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setMode(ThemeMode newMode) async {
    if (_mode == newMode) return;
    _mode = newMode;
    notifyListeners();
    await appPrefs.setString(_themeKey, newMode.toString());
  }
}

final ThemeController themeController = ThemeController();

import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  // 🧠 Singleton pattern (ek hi instance puri app me)
  static final AppPreferences _instance = AppPreferences._internal();
  factory AppPreferences() => _instance;
  AppPreferences._internal();

  SharedPreferences? _prefs;

  // ✅ Initialize (sirf ek baar call karna)
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // -----------------------------
  // 🧱 Generic Methods (Reusable)
  // -----------------------------
  Future<void> setString(String key, String value) async {
    await _prefs?.setString(key, value);
  }

  String? getString(String key) {
    return _prefs?.getString(key);
  }

  Future<void> setBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }

  Future<void> setInt(String key, int value) async {
    await _prefs?.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs?.getInt(key);
  }

  Future<void> remove(String key) async {
    await _prefs?.remove(key);
  }

  Future<void> clearAll() async {
    await _prefs?.clear();
  }
}

// ✅ Global instance (reusable across app)
final appPrefs = AppPreferences();

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the user's theme preference (system / light / dark) and persists it
/// across app restarts using shared_preferences.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController._(super.initial);

  static const _prefsKey = 'theme_mode';
  SharedPreferences? _prefs;

  /// Globally accessible instance, set once during [load].
  static late ThemeController instance;

  /// Loads the saved preference (defaults to system) before the app starts.
  static Future<ThemeController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    final controller = ThemeController._(_fromString(saved));
    controller._prefs = prefs;
    instance = controller;
    return controller;
  }

  Future<void> setMode(ThemeMode mode) async {
    if (mode == value) return;
    value = mode;
    await _prefs?.setString(_prefsKey, _toString(mode));
  }

  static ThemeMode _fromString(String? s) {
    switch (s) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _toString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

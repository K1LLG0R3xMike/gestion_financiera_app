import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeNotifier extends ChangeNotifier {
  // Alias para compatibilidad con main.dart
  Future<void> toggleMode() async {
    await toggle();
  }
  ThemeMode _mode;
  ThemeNotifier(this._mode);

  ThemeMode get mode => _mode;

  static Future<ThemeNotifier> init() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt('themeMode') ?? 0;
    return ThemeNotifier(themeIndex == 1 ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> toggle() async {
    _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeMode', _mode == ThemeMode.dark ? 1 : 0);
  }
}

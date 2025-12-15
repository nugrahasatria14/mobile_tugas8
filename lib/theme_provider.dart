import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String? _username;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  String? get username => _username;

  static const String _themekey = 'theme_key';
  static const String _usernameKey = 'username_key';

  ThemeProvider() {
    _loadData();
  }

  void _loadData() async {
    final prefs = await SharedPreferences.getInstance();

    final isDark = prefs.getBool(_themekey) ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;

    _username = prefs.getString(_usernameKey);

    notifyListeners();
  }

  void toggleTheme(bool isOn) async {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(_themekey, isOn);
  }

  void setUsername(String name) async {
    _username = name;
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_usernameKey, name);
    notifyListeners();
  }
}
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Color _primaryColor = Colors.blue;
  String? _backgroundImage;

  ThemeMode get themeMode => _themeMode;
  Color get primaryColor => _primaryColor;
  String? get backgroundImage => _backgroundImage;

  ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryColor,
      brightness: Brightness.light,
    ),
  );

  ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryColor,
      brightness: Brightness.dark,
    ),
  );

  // ===== SETTERS =====
  void setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('themeMode', mode.index);
  }

  void setPrimaryColor(Color color) async {
    _primaryColor = color;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('primaryColor', color.toARGB32());
  }

  void setBackgroundImage(String? path) async {
    _backgroundImage = path;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    if (path == null) {
      prefs.remove('bgImage');
    } else {
      prefs.setString('bgImage', path);
    }
  }

  // ===== LOAD SAVED SETTINGS =====
  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    _themeMode = ThemeMode.values[prefs.getInt('themeMode') ?? 0];
    _primaryColor = Color(prefs.getInt('primaryColor') ?? Colors.blue.toARGB32());
    _backgroundImage = prefs.getString('bgImage');

    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

Color tagColor(String tag) {
  const colors = {
    'Travel': Colors.blue,
    'Food': Colors.orange,
    'Erasmus': Colors.purple,
    'Ideas': Colors.green,
    'Culture': Colors.red,
    'Other': Colors.grey,
  };
  return colors[tag] ?? Colors.grey;
}

class AppTheme {
  static final lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: const Color(0xff212139),
    secondary: const Color(0xff1d2d44),
    tertiary: const Color(0xff735751),
    shadow: const Color(0xFF000000),

    error: Colors.redAccent,
    surface: Colors.white,

    onPrimary: Colors.white,
    onSecondary: Color(0xFF22223b),
    onSurface: Colors.black,
    onError: Colors.white,
  );

  static final darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: const Color(0xFFFFFFFF),
    secondary: const Color(0xff9e9ec6),
    tertiary: const Color(0xff7070aa),
    shadow: const Color(0xFFCFD0E8),
    error: Colors.redAccent,
    surface: const Color(0xff0a1015),

    onSecondary: Colors.white,
    onPrimary: const Color(0xFF11151c),
    onError: Colors.white,
    onSurface: Colors.white,
  );
}

class ThemePersistence {
  static const String _key = "isDarkMode";

  static Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isDark);
  }

  static Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(_key) ?? false;
    themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
  }
}

extension ThemeGetter on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  Color get primaryColor => colorScheme.primary;

  Color get secondaryColor => colorScheme.secondary;

  Color get surfaceColor => colorScheme.surface;

  Color get accentColor => colorScheme.tertiary;

}

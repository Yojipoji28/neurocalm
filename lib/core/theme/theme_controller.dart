import 'package:flutter/material.dart';

class ThemeController {
  ThemeController._();

  static final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.system);

  static bool get isDarkMode => themeMode.value == ThemeMode.dark;

  static void toggleTheme(bool value) {
    themeMode.value = value ? ThemeMode.dark : ThemeMode.light;
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/storage_service.dart';

class ThemeService extends GetxService {
  static ThemeService get to => Get.find();

  final _storage = StorageService.to;

  // Reactive theme mode — UI rebuilds when this changes
  late final Rx<ThemeMode> themeMode;

  Future<ThemeService> init() async {
    themeMode = Rx<ThemeMode>(_storage.getThemeMode());
    return this;
  }

  // ── Getters ───────────────────────────────────────────────────────
  bool get isLight => themeMode.value == ThemeMode.light;
  bool get isDark => themeMode.value == ThemeMode.dark;
  bool get isSystem => themeMode.value == ThemeMode.system;

  String get currentThemeLabel {
    switch (themeMode.value) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System Default';
    }
  }

  IconData get currentThemeIcon {
    switch (themeMode.value) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.brightness_auto;
    }
  }

  // ── Setters ───────────────────────────────────────────────────────
  void setTheme(ThemeMode mode) {
    themeMode.value = mode;
    Get.changeThemeMode(mode); // instantly changes app theme
    _storage.saveThemeMode(mode); // persists across app restarts
  }

  void setLight() => setTheme(ThemeMode.light);
  void setDark() => setTheme(ThemeMode.dark);
  void setSystem() => setTheme(ThemeMode.system);
}

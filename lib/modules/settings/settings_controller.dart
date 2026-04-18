import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/theme/theme_service.dart';

class SettingsController extends GetxController {
  final ThemeService _themeService = ThemeService.to;

  // Expose reactive theme mode for the view
  ThemeMode get currentThemeMode => _themeService.themeMode.value;
  String get currentThemeLabel => _themeService.currentThemeLabel;
  IconData get currentThemeIcon => _themeService.currentThemeIcon;

  // Theme options list for the bottom sheet
  final themeOptions = [
    const _ThemeOption(
      label: 'Light',
      subtitle: 'Always use light theme',
      icon: Icons.light_mode,
      mode: ThemeMode.light,
    ),
    const _ThemeOption(
      label: 'Dark',
      subtitle: 'Always use dark theme',
      icon: Icons.dark_mode,
      mode: ThemeMode.dark,
    ),
    const _ThemeOption(
      label: 'System Default',
      subtitle: 'Follow device theme setting',
      icon: Icons.brightness_auto,
      mode: ThemeMode.system,
    ),
  ];

  void onThemeSelected(ThemeMode mode) {
    Get.back(); // close bottom sheet first
    // Small delay so sheet close animation completes before theme switches
    Future.delayed(const Duration(milliseconds: 150), () {
      ThemeService.to.setTheme(mode);
    });
  }

  void showThemePicker() {
    Get.bottomSheet(
      _ThemePickerSheet(controller: this),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}

// ── Theme Option Model ────────────────────────────────────────────────────────
class _ThemeOption {
  final String label;
  final String subtitle;
  final IconData icon;
  final ThemeMode mode;

  const _ThemeOption({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.mode,
  });
}

// ── Theme Picker Bottom Sheet ─────────────────────────────────────────────────
class _ThemePickerSheet extends StatelessWidget {
  final SettingsController controller;

  const _ThemePickerSheet({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Choose Theme',
            style: Get.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          // Theme options
          ...controller.themeOptions.map(
            (option) => Obx(
              () => _ThemeOptionTile(
                option: option,
                isSelected: controller.currentThemeMode == option.mode,
                onTap: () => controller.onThemeSelected(option.mode),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Single Theme Option Tile ──────────────────────────────────────────────────
class _ThemeOptionTile extends StatelessWidget {
  final _ThemeOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF00C853);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? primary.withValues(alpha: 0.1)
                  : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? primary : Colors.grey.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              option.icon,
              color: isSelected ? primary : Colors.grey,
              size: 26,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: isSelected ? primary : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: primary, size: 22),
          ],
        ),
      ),
    );
  }
}

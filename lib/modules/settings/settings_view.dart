import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Appearance Section ──────────────────────────────────
          _buildSectionHeader('Appearance'),
          _buildCard([
            Obx(
              () => _buildSettingsTile(
                icon: controller.currentThemeIcon,
                title: 'Theme',
                subtitle: controller.currentThemeLabel,
                onTap: controller.showThemePicker,
              ),
            ),
          ]),

          const SizedBox(height: 24),

          // ── About Section ───────────────────────────────────────
          _buildSectionHeader('About'),
          _buildCard([
            _buildSettingsTile(
              icon: Icons.info_outline,
              title: 'App Version',
              subtitle: '1.0.0',
              showArrow: false,
            ),
            _buildDivider(),
            _buildSettingsTile(
              icon: Icons.description_outlined,
              title: 'Terms of Service',
              onTap: () {},
            ),
            _buildDivider(),
            _buildSettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              onTap: () {},
            ),
          ]),
        ],
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Color(0xFF00C853),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Card(margin: EdgeInsets.zero, child: Column(children: children));
  }

  Widget _buildDivider() => const Divider(height: 1, indent: 56);

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    VoidCallback? onTap,
    bool showArrow = true,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF00C853).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF00C853), size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle:
          subtitle != null
              ? Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              )
              : null,
      trailing:
          showArrow && onTap != null
              ? const Icon(Icons.chevron_right, color: Colors.grey)
              : null,
      onTap: onTap,
    );
  }
}

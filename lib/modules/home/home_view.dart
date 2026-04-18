import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EV Charging'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: controller.goToProfile,
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: controller.goToSettings,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: controller.logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${controller.userName}!',
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Find and charge your EV nearby.',
              style: Get.textTheme.bodyMedium?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            // Quick action cards placeholder
            _buildQuickCard(
              icon: Icons.ev_station,
              title: 'Find Chargers',
              subtitle: 'Locate nearby EV stations',
              color: const Color(0xFF00C853),
            ),
            const SizedBox(height: 16),
            _buildQuickCard(
              icon: Icons.history,
              title: 'Charging History',
              subtitle: 'View your past sessions',
              color: const Color(0xFF1A237E),
            ),
            const SizedBox(height: 16),
            _buildQuickCard(
              icon: Icons.account_balance_wallet,
              title: 'Wallet',
              subtitle: 'Manage your credits',
              color: const Color(0xFFFF6F00),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.grey, fontSize: 13),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

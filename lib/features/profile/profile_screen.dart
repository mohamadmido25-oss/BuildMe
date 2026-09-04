import 'package:flutter/material.dart';

import '../../shared/widgets/app_scaffold.dart';
import '../../core/constants/app_spacing.dart';

import '../../core/services/notification_service.dart';

import '../../shared/providers/health_provider.dart';
import '../../shared/providers/task_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/level_progress.dart';
import 'widgets/premium_card.dart';
import 'widgets/profile_stats.dart';
import 'widgets/achievements.dart';
import 'widgets/settings_tile.dart';
import 'widgets/logout_tile.dart';
import 'dialogs/device_selector_dialog.dart';
import '../settings/my_places_screen.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showNotificationSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text("Notification Settings", style: TextStyle(color: Colors.white)),
        content: Consumer<HealthProvider>(
          builder: (context, health, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SwitchListTile(
                  title: const Text("Water Reminders", style: TextStyle(color: Colors.white70)),
                  value: health.waterRemindersEnabled,
                  onChanged: (val) => health.toggleWaterReminders(val),
                ),
                const ListTile(
                  title: Text("Asia Voice Coaching", style: TextStyle(color: Colors.white70)),
                  subtitle: Text("Always enabled in development", style: TextStyle(color: Colors.white38, fontSize: 12)),
                ),
              ],
            );
          },
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Done")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProfileHeader(),

            const SizedBox(height: AppSpacing.xl),

            const LevelProgress(),

            const SizedBox(height: AppSpacing.xl),

            const PremiumCard(),

            const SizedBox(height: AppSpacing.xl),

            const ProfileStats(),

            const SizedBox(height: AppSpacing.xl),

            const Achievements(),

            const SizedBox(height: AppSpacing.xl),

            const SettingsTile(
              icon: Icons.person_outline_rounded,
              title: "Account",
              subtitle: "Personal information",
            ),

            const SizedBox(height: AppSpacing.md),

            SettingsTile(
              icon: Icons.watch_rounded,
              title: "Wearable Device",
              subtitle: "Connect Mi Fitness or Samsung Health",
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => const DeviceSelectorDialog(),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            SettingsTile(
              icon: Icons.notifications_none_rounded,
              title: "Notifications",
              subtitle: "Reminders & Coaching",
              onTap: () => _showNotificationSettings(context),
            ),

            const SizedBox(height: AppSpacing.md),

            SettingsTile(
              icon: Icons.location_on_outlined,
              title: "My Places",
              subtitle: "Home, Work & Gym locations",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MyPlacesScreen()),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            SettingsTile(
              icon: Icons.record_voice_over_rounded,
              title: "Test Asia's Voice",
              subtitle: "Hear how your AI assistant sounds",
              onTap: () {
                NotificationService.showNotification(
                  id: 0,
                  title: "تجربة ناجحة!",
                  body: "أنا صوت آسيا، مساعدتك الشخصية في BuildMe.",
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            const SettingsTile(
              icon: Icons.lock_outline_rounded,
              title: "Privacy",
              subtitle: "Security & permissions",
            ),

            const SizedBox(height: AppSpacing.md),

            const SettingsTile(
              icon: Icons.palette_outlined,
              title: "Appearance",
              subtitle: "Theme & colors",
            ),

            const SizedBox(height: AppSpacing.md),

            const SettingsTile(
              icon: Icons.help_outline_rounded,
              title: "Help & Support",
              subtitle: "FAQ and contact us",
            ),

            const SizedBox(height: AppSpacing.xl),

            const LogoutTile(),
          ],
        ),
      ),
    );
  }
}
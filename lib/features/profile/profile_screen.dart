import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../shared/widgets/app_scaffold.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/notification_service.dart';
import '../../shared/providers/health_provider.dart';
import '../../shared/providers/app_provider.dart';
import 'widgets/profile_header.dart';
import 'widgets/level_progress.dart';
import 'widgets/premium_card.dart';
import 'widgets/profile_stats.dart';
import 'widgets/achievements.dart';
import 'widgets/settings_tile.dart';
import 'widgets/logout_tile.dart';
import 'dialogs/device_selector_dialog.dart';
import '../settings/my_places_screen.dart';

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

  void _showAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text("Account Details", style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.person, color: AppColors.primary),
              title: Text("Mohamed Mostafa", style: TextStyle(color: Colors.white)),
              subtitle: Text("BuildMe Champion", style: TextStyle(color: Colors.white54)),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.email_outlined, color: AppColors.primary),
              title: Text("Connected Account", style: TextStyle(color: Colors.white)),
              subtitle: Text("mido.buildme@gmail.com", style: TextStyle(color: Colors.white54)),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.security, color: Colors.greenAccent),
              title: Text("Data Sync", style: TextStyle(color: Colors.white)),
              subtitle: Text("Offline Hive + Cloud Secured", style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text("Privacy & Security", style: TextStyle(color: Colors.white)),
        content: const Text(
          "بياناتك مخزنة محلياً بالكامل عبر Hive ومشفرة.\n\n"
          "• لا تتم مشاركة قياسات InBody أو المهام مع أي جهة خارجية.\n"
          "• محادثاتك مع المساعد آسيا تُعالج بأعلى معايير الأمان المباشر عبر Google AI.",
          style: TextStyle(color: Colors.white70, height: 1.5),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Got it")),
        ],
      ),
    );
  }

  void _showAppearanceDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text("Appearance & Theme", style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.dark_mode_rounded, color: AppColors.primary),
              title: const Text("Deep Dark (BuildMe Default)", style: TextStyle(color: Colors.white)),
              trailing: const Icon(Icons.check, color: AppColors.primary),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.palette_outlined, color: Colors.purpleAccent),
              title: const Text("Cyberpunk Violet", style: TextStyle(color: Colors.white54)),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Cyberpunk theme will be active in next update!")),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text("Help & Support", style: TextStyle(color: Colors.white)),
        content: const Text(
          "تحتاج مساعدة أو لديك اقتراح لميزة جديدة؟\n\n"
          "• يمكنك دائماً سؤال 'آسيا' في تبويب الذكاء الاصطناعي.\n"
          "• الدعم الفني: support@buildme.app\n"
          "• النسخة الحالية: BuildMe v1.0.0 (Release Candidate)",
          style: TextStyle(color: Colors.white70, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AppProvider>().setTab(2); // سؤال آسيا
            },
            child: const Text("Ask Asia Now"),
          ),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
        ],
      ),
    );
  }

  void _showUpgradeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Row(
          children: const [
            Icon(Icons.workspace_premium_rounded, color: Colors.amber, size: 28),
            SizedBox(width: 8),
            Text("BuildMe Pro", style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("استمتع بكافة الميزات الاحترافية دون حدود:", style: TextStyle(color: Colors.white70)),
            SizedBox(height: 12),
            Text("✓ استشارات صوتية غير محدودة مع آسيا", style: TextStyle(color: Colors.white)),
            SizedBox(height: 6),
            Text("✓ تحليلات ذكية متقدمة لقياسات InBody", style: TextStyle(color: Colors.white)),
            SizedBox(height: 6),
            Text("✓ تزامن لحظي وسحابي متعدد الأجهزة", style: TextStyle(color: Colors.white)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Maybe Later")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade700),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("مبروك! حسابك مفعل بالفعل بكامل صلاحيات Pro للتطوير.")),
              );
            },
            child: const Text("Activate Pro", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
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
            InkWell(
              onTap: () => _showUpgradeDialog(context),
              borderRadius: BorderRadius.circular(16),
              child: const PremiumCard(),
            ),
            const SizedBox(height: AppSpacing.xl),
            const ProfileStats(),
            const SizedBox(height: AppSpacing.xl),
            const Achievements(),
            const SizedBox(height: AppSpacing.xl),
            SettingsTile(
              icon: Icons.person_outline_rounded,
              title: "Account",
              subtitle: "Personal information",
              onTap: () => _showAccountDialog(context),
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
            SettingsTile(
              icon: Icons.lock_outline_rounded,
              title: "Privacy",
              subtitle: "Security & permissions",
              onTap: () => _showPrivacyDialog(context),
            ),
            const SizedBox(height: AppSpacing.md),
            SettingsTile(
              icon: Icons.palette_outlined,
              title: "Appearance",
              subtitle: "Theme & colors",
              onTap: () => _showAppearanceDialog(context),
            ),
            const SizedBox(height: AppSpacing.md),
            SettingsTile(
              icon: Icons.help_outline_rounded,
              title: "Help & Support",
              subtitle: "FAQ and contact us",
              onTap: () => _showHelpDialog(context),
            ),
            const SizedBox(height: AppSpacing.xl),
            const LogoutTile(),
          ],
        ),
      ),
    );
  }
}

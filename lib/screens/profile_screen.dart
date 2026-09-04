import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppStateProvider>(context);
    final isDark = app.isDarkMode;
    final cardBg = isDark ? const Color(0xFF14131D) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(app.tr('Profile'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Details Card
          Row(
            children: [
              Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF7C3AED), width: 2),
                  color: isDark ? const Color(0xFF1E1C2B) : const Color(0xFFE5E7EB),
                ),
                child: const Icon(Icons.person, size: 45, color: Color(0xFF7C3AED)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Mohamed Mostafa', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 2),
                    const Text('mohamed.mostafa@example.com', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7C3AED).withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('📈 Level ${app.level}', style: const TextStyle(fontSize: 10, color: Color(0xFF9061F9), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Stats Bar (تفاعلية تماماً وتتأثر بإنجاز المهام)
          Row(
            children: [
              _buildStatItem(Icons.local_fire_department, '${app.streak}', app.tr('Day Streak'), Colors.orangeAccent, cardBg, isDark),
              _buildStatItem(Icons.bolt, '${app.xp}', 'Total XP', Colors.purpleAccent, cardBg, isDark),
              _buildStatItem(Icons.track_changes, '${app.completedTasksCount}', 'Tasks Done', Colors.blueAccent, cardBg, isDark),
              _buildStatItem(Icons.emoji_events, '8', 'Badges', Colors.amberAccent, cardBg, isDark),
            ],
          ),
          const SizedBox(height: 24),

          // Theme Toggle
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: ListTile(
              leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: const Color(0xFF9061F9)),
              title: Text(app.tr('Theme'), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              subtitle: Text(isDark ? 'Dark Mode' : 'Light Mode', style: const TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: Switch(
                value: isDark,
                activeColor: const Color(0xFF7C3AED),
                onChanged: (_) => app.toggleTheme(),
              ),
            ),
          ),

          // Language Selector
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: ListTile(
              leading: const Icon(Icons.language, color: Color(0xFF9061F9)),
              title: Text(app.tr('Language'), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              subtitle: Text(app.locale == 'en' ? 'English' : 'العربية', style: const TextStyle(fontSize: 11, color: Colors.grey)),
              trailing: DropdownButton<String>(
                value: app.locale,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'ar', child: Text('العربية')),
                ],
                onChanged: (val) {
                  if (val != null) app.setLocale(val);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildStatItem(IconData icon, String val, String label, Color color, Color cardBg, bool isDark) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        ),
        child: Column(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(height: 6),
            Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 8, color: Colors.grey), maxLines: 1),
          ],
        ),
      ),
    );
  }
}

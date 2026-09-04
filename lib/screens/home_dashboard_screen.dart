import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppStateProvider>(context);
    final isDark = app.isDarkMode;
    final cardBg = isDark ? const Color(0xFF14131D) : Colors.white;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF09090E) : const Color(0xFFF9FAFB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF7C3AED).withAlpha(50),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.bolt_rounded, color: Color(0xFF9061F9), size: 24),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BuildMe',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    letterSpacing: 0.5,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const Text(
                  'PLAN • FOCUS • ACHIEVE',
                  style: TextStyle(fontSize: 8, color: Colors.grey, letterSpacing: 1),
                ),
              ],
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF161522) : const Color(0xFFF3F4F6),
              shape: BoxShape.circle,
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: IconButton(
              icon: Icon(Icons.notifications_none_rounded, size: 20, color: isDark ? Colors.white : Colors.black87),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        children: [
          // Banner Coach Asia with Actual Asset Image
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1D1730), const Color(0xFF141320)]
                    : [const Color(0xFFEDE9FE), Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF7C3AED).withAlpha(60)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/Asia.png',
                    width: 95,
                    height: 120,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 95,
                      height: 120,
                      color: const Color(0xFF7C3AED).withAlpha(50),
                      child: const Icon(Icons.person, size: 48, color: Color(0xFF9061F9)),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        app.tr('Good Morning'),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                      const Text(
                        'Mohamed 👋',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF9061F9)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        app.locale == 'ar'
                            ? 'أنا آسيا، مدربتك الذكية.\nجاهزون لتحقيق إنجازات اليوم؟'
                            : "I'm Asia, your personal AI coach.\nLet's make today count.",
                        style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.3),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF7C3AED),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        ),
                        onPressed: () {},
                        label: Text(app.tr('Start My Day'), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
                        icon: const Icon(Icons.arrow_forward_rounded, size: 14, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Today's Plan Stats
          Text(app.tr('Today Plan'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildPlanCard(Icons.track_changes_rounded, '${app.tasks.length}', 'Missions\nToday', Colors.deepPurpleAccent, cardBg, isDark),
              const SizedBox(width: 10),
              _buildPlanCard(Icons.access_time_rounded, '2h 15m', 'Estimated\nTime', Colors.blueAccent, cardBg, isDark),
              const SizedBox(width: 10),
              _buildPlanCard(Icons.local_fire_department_rounded, '${app.streak}', 'Day\nStreak', Colors.orangeAccent, cardBg, isDark),
            ],
          ),
          const SizedBox(height: 24),

          // Missions List
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(app.tr('Today Missions'), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const Text("View All >", style: TextStyle(fontSize: 12, color: Color(0xFF9061F9), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          ...app.tasks.take(3).map((t) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        t.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: t.isCompleted ? const Color(0xFF7C3AED) : Colors.grey,
                        size: 20,
                      ),
                      onPressed: () => app.toggleTask(t.id),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        t.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          decoration: t.isCompleted ? TextDecoration.lineThrough : null,
                          color: t.isCompleted ? Colors.grey : null,
                        ),
                      ),
                    ),
                    Icon(Icons.bolt, color: const Color(0xFF9061F9), size: 18),
                  ],
                ),
              )),

          const SizedBox(height: 20),
          // Level progress
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Row(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(
                        value: app.completionRate,
                        strokeWidth: 5,
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)),
                        backgroundColor: Colors.grey.withAlpha(50),
                      ),
                    ),
                    Text('${(app.completionRate * 100).toInt()}%', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Level ${app.level}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('XP ${app.xp} / ${app.level * 400 + 1000}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                const Icon(Icons.military_tech_rounded, color: Colors.purpleAccent, size: 30),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  static Widget _buildPlanCard(IconData icon, String val, String title, Color color, Color cardBg, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: color.withAlpha(40),
              child: Icon(icon, size: 16, color: color),
            ),
            const SizedBox(height: 10),
            Text(val, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

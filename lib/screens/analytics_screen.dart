import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(app.tr('Stats'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text('Track your progress, see your growth.', style: TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.calendar_today_rounded), onPressed: () {}),
          IconButton(icon: const Icon(Icons.tune_rounded), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1F1633), const Color(0xFF141320)]
                    : [const Color(0xFFEDE9FE), Colors.white],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF7C3AED).withAlpha(50)),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: Color(0xFF7C3AED),
                  child: Icon(Icons.insights_rounded, size: 36, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Great job, Mohamed! 👏', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      const Text("You're building an amazing routine. Keep going!", style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.local_fire_department, color: Colors.orangeAccent, size: 16),
                          Text(' ${app.streak} Days', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 12),
                          const Icon(Icons.bolt, color: Colors.purpleAccent, size: 16),
                          Text(' ${app.xp} XP', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _buildMetricBox('Completion Rate', '${(app.completionRate * 100).toInt()}%', 'Well done! 🎯', Colors.purpleAccent, cardBg, isDark),
              const SizedBox(width: 10),
              _buildMetricBox('Total Tasks', '${app.tasks.length}', '${app.completedTasksCount} Completed', Colors.greenAccent, cardBg, isDark),
              const SizedBox(width: 10),
              _buildMetricBox('Productivity', '85', 'Excellent! 🔥', Colors.amberAccent, cardBg, isDark),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Tasks by Category', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                _buildProgBar('Health', 0.90, Colors.purpleAccent),
                _buildProgBar('Learning', 0.75, Colors.orangeAccent),
                _buildProgBar('Personal Growth', 0.65, Colors.greenAccent),
                _buildProgBar('Work', 0.55, Colors.blueAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildMetricBox(String title, String val, String sub, Color color, Color cardBg, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 10, color: Colors.grey), maxLines: 1),
            const SizedBox(height: 8),
            Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(sub, style: const TextStyle(fontSize: 9, color: Colors.grey), textAlign: TextAlign.center, maxLines: 1),
          ],
        ),
      ),
    );
  }

  static Widget _buildProgBar(String label, double val, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 11)),
              Text('${(val * 100).toInt()}%', style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: val,
            color: color,
            backgroundColor: Colors.grey.withAlpha(40),
            borderRadius: BorderRadius.circular(6),
          ),
        ],
      ),
    );
  }
}

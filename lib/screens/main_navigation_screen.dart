import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import 'home_dashboard_screen.dart';
import 'tasks_screen.dart';
import 'asia_chat_screen.dart';
import 'safe_space_screen.dart';
import 'analytics_screen.dart';
import 'profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    HomeDashboardScreen(),
    TasksScreen(),
    AsiaChatScreen(),
    SafeSpaceScreen(),
    AnalyticsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppStateProvider>(context);
    final isDark = app.isDarkMode;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF0D0C13) : Colors.white,
          border: Border(top: BorderSide(color: isDark ? const Color(0xFF1E1C2B) : const Color(0xFFE5E7EB), width: 1)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF7C3AED),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 10),
          items: [
            BottomNavigationBarItem(icon: const Icon(Icons.home_filled), label: app.tr('Home')),
            BottomNavigationBarItem(icon: const Icon(Icons.check_circle_outline), label: app.tr('Tasks')),
            BottomNavigationBarItem(icon: const Icon(Icons.smart_toy_outlined), label: app.tr('AI Coach')),
            BottomNavigationBarItem(icon: const Icon(Icons.spa_outlined), label: app.tr('Safe Space')),
            BottomNavigationBarItem(icon: const Icon(Icons.bar_chart_rounded), label: app.tr('Stats')),
            BottomNavigationBarItem(icon: const Icon(Icons.person_outline), label: app.tr('Profile')),
          ],
        ),
      ),
    );
  }
}

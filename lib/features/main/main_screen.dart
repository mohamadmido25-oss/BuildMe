import 'package:flutter/material.dart';

import '../analytics/analytics_screen.dart';
import '../asia/asia_screen.dart';
import '../home/home_screen.dart';
import '../profile/profile_screen.dart';
import '../tasks/tasks_screen.dart';
import '../../shared/widgets/bottom_nav.dart';
import '../../shared/providers/app_provider.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // استخدام AppProvider للتحكم في الـ index من أي مكان
  int _currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    TasksScreen(),
    AsiaScreen(),
    AnalyticsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return Scaffold(
          body: SafeArea(
            child: IndexedStack(
              index: appProvider.currentTabIndex,
              children: pages,
            ),
          ),
          bottomNavigationBar: BottomNav(
            currentIndex: appProvider.currentTabIndex,
            onTap: (index) {
              appProvider.setTab(index);
            },
          ),
        );
      },
    );
  }
}
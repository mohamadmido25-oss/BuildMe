import 'package:flutter/material.dart';

import '../../shared/widgets/app_scaffold.dart';
import 'widgets/missions_card.dart';
import 'widgets/quick_actions.dart';
import 'widgets/today_plan_card.dart';
import 'widgets/water_tracker_card.dart';
import 'widgets/welcome_card.dart';
import 'widgets/weekly_progress_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WelcomeCard(),
            SizedBox(height: 20),
            TodayPlanCard(),
            SizedBox(height: 20),
            WaterTrackerCard(),
            SizedBox(height: 20),
            WeeklyProgressCard(),
            SizedBox(height: 20),
            MissionsCard(),
            SizedBox(height: 20),
            QuickActions(),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
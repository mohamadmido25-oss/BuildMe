import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import 'hero_stat_item.dart';

class HeroStatsRow extends StatelessWidget {
  const HeroStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        HeroStatItem(
          icon: Icons.local_fire_department_rounded,
          color: Colors.orange,
          value: "17",
          title: "Streak",
        ),
        SizedBox(width: AppSpacing.sm), // تقليل المسافة من md لـ sm
        HeroStatItem(
          icon: Icons.check_circle_rounded,
          color: Colors.green,
          value: "48",
          title: "Tasks",
        ),
        SizedBox(width: AppSpacing.sm),
        HeroStatItem(
          icon: Icons.schedule_rounded,
          color: Colors.cyan,
          value: "5.8h",
          title: "Focus",
        ),
        SizedBox(width: AppSpacing.sm),
        HeroStatItem(
          icon: Icons.workspace_premium_rounded,
          color: Colors.amber,
          value: "8",
          title: "Level",
        ),
      ],
    );
  }
}
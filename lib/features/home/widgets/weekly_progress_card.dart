import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/providers/task_provider.dart';
import '../../../shared/providers/health_provider.dart';
import '../../../shared/widgets/glass_card.dart';

class WeeklyProgressCard extends StatelessWidget {
  const WeeklyProgressCard({super.key});

  Widget _item({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withOpacity(.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 26,
            ),
          ),

          const SizedBox(height: 12),

          FittedBox(
            child: Text(
              value,
              style: AppTextStyles.onDark(
                AppTextStyles.headlineMedium,
              ),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: AppTextStyles.subtitleDark(
              AppTextStyles.bodySmall,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<TaskProvider, HealthProvider>(
      builder: (context, taskProvider, healthProvider, child) {
        final percentage = (taskProvider.completionRate * 100).toInt();

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Weekly Progress",
                style: AppTextStyles.onDark(
                  AppTextStyles.headlineSmall,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              Row(
                children: [
                  _item(
                    icon: Icons.local_fire_department_rounded,
                    title: "Streak",
                    value: taskProvider.globalStreak.toString(),
                    color: Colors.orange,
                  ),

                  _item(
                    icon: Icons.directions_walk_rounded,
                    title: "Steps",
                    value: healthProvider.steps.toString(),
                    color: Colors.cyan,
                  ),

                  _item(
                    icon: Icons.trending_up_rounded,
                    title: "Progress",
                    value: "$percentage%",
                    color: Colors.green,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
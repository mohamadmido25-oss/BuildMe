import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import 'mission_tile.dart';

import 'package:provider/provider.dart';
import '../../../shared/providers/task_provider.dart';
import '../../../models/task_model.dart';

class MissionsCard extends StatelessWidget {
  const MissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final pendingTasks = taskProvider.pendingTasks.take(3).toList();

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Today's Missions",
                style: AppTextStyles.onDark(
                  AppTextStyles.headlineSmall,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              if (pendingTasks.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: Text(
                      "No pending missions! 🌟\nAdd a task to stay productive.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                )
              else
                ...pendingTasks.map((task) => MissionTile(
                  title: task.title,
                  subtitle: task.description ?? "No description",
                  icon: task.category == TaskCategory.health
                      ? Icons.fitness_center
                      : Icons.task_alt_rounded,
                  color: task.priority == 3 ? Colors.redAccent : AppColors.primary,
                  completed: task.completed,
                  streak: task.streakCount,
                )),
            ],
          ),
        );
      },
    );
  }
}
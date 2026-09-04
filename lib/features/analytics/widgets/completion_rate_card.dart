import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

import 'package:provider/provider.dart';
import '../../../shared/providers/task_provider.dart';

class CompletionRateCard extends StatelessWidget {
  const CompletionRateCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        final percentage = (taskProvider.completionRate * 100).toInt();

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Completion Rate",
                style: AppTextStyles.onDark(
                  AppTextStyles.titleLarge,
                ),
              ),

              const SizedBox(height: 24),

              Center(
                child: SizedBox(
                  width: 180, // زيادة لـ 180
                  height: 180,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 180,
                        height: 180,
                        child: CircularProgressIndicator(
                          value: taskProvider.completionRate,
                          strokeWidth: 12,
                          backgroundColor: Colors.white10,
                          valueColor: const AlwaysStoppedAnimation(
                            AppColors.primary,
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "$percentage%",
                            style: AppTextStyles.onDark(
                              AppTextStyles.headlineLarge,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Completed",
                            style: AppTextStyles.subtitleDark(
                              AppTextStyles.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Completed Tasks",
                    style: AppTextStyles.subtitleDark(
                      AppTextStyles.bodyMedium,
                    ),
                  ),
                  Text(
                    "${taskProvider.completedCount} / ${taskProvider.totalTasks}",
                    style: AppTextStyles.onDark(
                      AppTextStyles.titleMedium,
                    ),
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
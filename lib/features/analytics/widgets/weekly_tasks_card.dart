import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class WeeklyTasksCard extends StatelessWidget {
  const WeeklyTasksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final values = [8, 5, 9, 6, 11, 7, 10];
    const labels = ["M", "T", "W", "T", "F", "S", "S"];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Weekly Activity",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            height: 220, // زيادة الطول من 180 لـ 220
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(values.length, (index) {
                final h = values[index] * 12.0;

                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      width: 24,
                      height: h,
                      decoration: BoxDecoration(
                        color: index == 4
                            ? AppColors.primary
                            : Colors.white24,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      labels[index],
                      style: AppTextStyles.subtitleDark(
                        AppTextStyles.bodySmall,
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class AIInsightCard extends StatelessWidget {
  const AIInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppRadius.xl,
            child: Image.asset(
              "assets/images/asia.png",
              width: 80, // تقليل العرض قليلاً
              // حذف الطول الثابت (كان 120)
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "AI Insight",
                      style: AppTextStyles.onDark(
                        AppTextStyles.titleLarge,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Text(
                  "You are most productive between 8:00 AM and 11:00 AM.",
                  style: AppTextStyles.onDark(
                    AppTextStyles.titleMedium,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Asia recommends moving your most important tasks to the morning. Your consistency has improved by 12% compared to last week.",
                  style: AppTextStyles.subtitleDark(
                    AppTextStyles.bodyMedium,
                  ),
                ),

                const SizedBox(height: 18),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: .12),
                    borderRadius: AppRadius.lg,
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: .25),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.psychology_alt_rounded,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "View Full Analysis",
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
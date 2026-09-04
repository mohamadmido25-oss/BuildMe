import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import 'hero_stats_row.dart';

class AnalyticsHeroCard extends StatelessWidget {
  const AnalyticsHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: AppRadius.xl,
                child: Image.asset(
                  "assets/images/asia.png",
                  width: 100, // تقليل العرض قليلاً لتوفير مساحة للنصوص
                  // حذف الطول الثابت لجعل الكارت مرن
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
                          "Asia Analysis",
                          style: AppTextStyles.onDark(
                            AppTextStyles.titleLarge,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      "You maintained an 87% completion rate during the last 7 days.",
                      style: AppTextStyles.onDark(
                        AppTextStyles.titleMedium,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Your best day was Tuesday.\nYour peak focus time was between 8:00 AM and 11:00 AM.\nKeep scheduling deep work in that period.",
                      style: AppTextStyles.subtitleDark(
                        AppTextStyles.bodyMedium,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.12),
                        borderRadius: AppRadius.lg,
                        border: Border.all(
                          color: AppColors.primary.withOpacity(.25),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            color: AppColors.primary,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Explain More",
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

          const SizedBox(height: 24),

          const HeroStatsRow(),
        ],
      ),
    );
  }
}
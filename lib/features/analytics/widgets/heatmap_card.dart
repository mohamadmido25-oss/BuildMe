import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class HeatmapCard extends StatelessWidget {
  const HeatmapCard({super.key});

  @override
  Widget build(BuildContext context) {
    final levels = [
      0.15, 0.30, 0.75, 0.45, 0.90, 0.60, 0.20,
      0.10, 0.55, 0.80, 0.25, 0.65, 1.00, 0.40,
      0.35, 0.70, 0.50, 0.85, 0.30, 0.95, 0.45,
      0.20, 0.60, 0.90, 0.40, 0.75, 0.55, 0.25,
    ];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Focus Heatmap",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 24),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: levels.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(levels[index]),
                  borderRadius: AppRadius.md,
                ),
              );
            },
          ),

          const SizedBox(height: AppSpacing.lg),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Less",
                style: AppTextStyles.subtitleDark(
                  AppTextStyles.bodySmall,
                ),
              ),
              Row(
                children: List.generate(
                  5,
                      (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(
                        .2 + (i * .2),
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              Text(
                "More",
                style: AppTextStyles.subtitleDark(
                  AppTextStyles.bodySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
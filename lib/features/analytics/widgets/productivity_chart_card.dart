import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class ProductivityChartCard extends StatelessWidget {
  const ProductivityChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    final points = [72, 85, 63, 90, 78, 96, 88];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Productivity Trend",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            height: 240, // زيادة الطول من 200 لـ 240 لتجنب الـ Overflow
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(
                points.length,
                    (index) {
                  final height = points[index] * 1.5;

                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "${points[index]}",
                            style: AppTextStyles.subtitleDark(
                              AppTextStyles.bodySmall,
                            ),
                          ),

                          const SizedBox(height: 6),

                          AnimatedContainer(
                            duration: const Duration(
                              milliseconds: 500,
                            ),
                            height: height,
                            decoration: BoxDecoration(
                              color: index == points.length - 1
                                  ? AppColors.primary
                                  : Colors.white24,
                              borderRadius: AppRadius.lg,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            ["M", "T", "W", "T", "F", "S", "S"][index],
                            style: AppTextStyles.subtitleDark(
                              AppTextStyles.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
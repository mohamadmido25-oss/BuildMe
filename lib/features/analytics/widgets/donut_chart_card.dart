import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class DonutChartCard extends StatelessWidget {
  const DonutChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Focus Distribution",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 24),

          Center(
            child: SizedBox(
              width: 190, // زيادة من 170 لـ 190
              height: 190,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 190,
                    height: 190,
                    child: CircularProgressIndicator(
                      value: .72,
                      strokeWidth: 18,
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
                        "72%",
                        style: AppTextStyles.onDark(
                          AppTextStyles.headlineLarge,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Deep Work",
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

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _Legend(
                color: AppColors.primary,
                title: "Deep",
              ),
              _Legend(
                color: Colors.orange,
                title: "Meetings",
              ),
              _Legend(
                color: Colors.green,
                title: "Learning",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String title;

  const _Legend({
    required this.color,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          title,
          style: AppTextStyles.subtitleDark(
            AppTextStyles.bodySmall,
          ),
        ),
      ],
    );
  }
}
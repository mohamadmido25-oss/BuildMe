import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class ProductivityGaugeCard extends StatelessWidget {
  const ProductivityGaugeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Productivity Score",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 28),

          LinearProgressIndicator(
            value: .82,
            minHeight: 12,
            borderRadius: BorderRadius.circular(20),
            backgroundColor: Colors.white10,
            valueColor: const AlwaysStoppedAnimation(
              AppColors.primary,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "82 / 100",
                style: AppTextStyles.onDark(
                  AppTextStyles.headlineMedium,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "+12%",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            "Better than last week. Keep your current morning routine.",
            style: AppTextStyles.subtitleDark(
              AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class CategoryProgressCard extends StatelessWidget {
  const CategoryProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Category Progress",
            style: AppTextStyles.onDark(
              AppTextStyles.titleLarge,
            ),
          ),

          const SizedBox(height: 24),

          _item("Health", .90, Colors.green),

          const SizedBox(height: AppSpacing.lg),

          _item("Work", .78, AppColors.primary),

          const SizedBox(height: AppSpacing.lg),

          _item("Learning", .64, Colors.orange),

          const SizedBox(height: AppSpacing.lg),

          _item("Personal", .52, Colors.cyan),
        ],
      ),
    );
  }

  Widget _item(
      String title,
      double value,
      Color color,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.onDark(
                  AppTextStyles.bodyLarge,
                ),
              ),
            ),
            Text(
              "${(value * 100).toInt()}%",
              style: AppTextStyles.subtitleDark(
                AppTextStyles.bodyMedium,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            backgroundColor: Colors.white10,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}
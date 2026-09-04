import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: AppRadius.xl,
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: AppRadius.xl,
              child: Image.asset(
                "assets/images/asia.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.lg),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Mohamed Mostafa",
                  style: AppTextStyles.onDark(
                    AppTextStyles.titleLarge,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Level 8 • Productivity Master",
                  style: AppTextStyles.subtitleDark(
                    AppTextStyles.bodyMedium,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(
                      Icons.local_fire_department_rounded,
                      color: Colors.orange,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      "17 Day Streak",
                      style: AppTextStyles.onDark(
                        AppTextStyles.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(.15),
              borderRadius: AppRadius.lg,
            ),
            child: const Icon(
              Icons.edit_outlined,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
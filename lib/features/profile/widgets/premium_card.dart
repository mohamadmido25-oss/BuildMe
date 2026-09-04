import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class PremiumCard extends StatelessWidget {
  const PremiumCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: AppRadius.xl,
          gradient: LinearGradient(
            colors: [
              AppColors.primary.withOpacity(.22),
              Colors.deepPurple.withOpacity(.08),
            ],
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.15),
                borderRadius: AppRadius.lg,
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Colors.amber,
                size: 34,
              ),
            ),

            const SizedBox(width: AppSpacing.lg),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "BuildMe Premium",
                    style: AppTextStyles.onDark(
                      AppTextStyles.titleLarge,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Unlock AI Coach, unlimited habits, advanced analytics and cloud sync.",
                    style: AppTextStyles.subtitleDark(
                      AppTextStyles.bodyMedium,
                    ),
                  ),

                  const SizedBox(height: 14),

                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text("Upgrade Now"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class Achievements extends StatelessWidget {
  const Achievements({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Achievements",
          style: AppTextStyles.onDark(
            AppTextStyles.titleLarge,
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        SizedBox(
          height: 140, // زيادة الطول من 120 لـ 140 لمنع الـ Overflow
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: const [
              _AchievementCard(
                icon: Icons.local_fire_department,
                color: Colors.orange,
                title: "17 Days",
              ),
              SizedBox(width: AppSpacing.md),
              _AchievementCard(
                icon: Icons.workspace_premium,
                color: Colors.amber,
                title: "Level 8",
              ),
              SizedBox(width: AppSpacing.md),
              _AchievementCard(
                icon: Icons.psychology,
                color: AppColors.primary,
                title: "AI Master",
              ),
              SizedBox(width: AppSpacing.md),
              _AchievementCard(
                icon: Icons.emoji_events,
                color: Colors.green,
                title: "Top Focus",
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;

  const _AchievementCard({
    required this.icon,
    required this.color,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: SizedBox(
        width: 110,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: color.withOpacity(.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 28,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.onDark(
                AppTextStyles.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
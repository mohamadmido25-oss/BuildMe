import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class ProfileStats extends StatelessWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Statistics",
          style: AppTextStyles.onDark(
            AppTextStyles.titleLarge,
          ),
        ),

        const SizedBox(height: AppSpacing.lg),

        Row(
          children: const [
            Expanded(
              child: _StatCard(
                icon: Icons.check_circle_rounded,
                color: Colors.green,
                value: "482",
                title: "Completed",
              ),
            ),

            SizedBox(width: AppSpacing.md),

            Expanded(
              child: _StatCard(
                icon: Icons.local_fire_department_rounded,
                color: Colors.orange,
                value: "17",
                title: "Streak",
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.md),

        Row(
          children: const [
            Expanded(
              child: _StatCard(
                icon: Icons.schedule_rounded,
                color: AppColors.primary,
                value: "326h",
                title: "Focus",
              ),
            ),

            SizedBox(width: AppSpacing.md),

            Expanded(
              child: _StatCard(
                icon: Icons.emoji_events_rounded,
                color: Colors.amber,
                value: "24",
                title: "Badges",
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String title;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(.15),
              borderRadius: AppRadius.lg,
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            value,
            style: AppTextStyles.onDark(
              AppTextStyles.headlineMedium,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: AppTextStyles.subtitleDark(
              AppTextStyles.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
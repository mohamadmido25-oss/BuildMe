import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Today's Tasks",
            style: AppTextStyles.onDark(
              AppTextStyles.headlineMedium,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Keep going! You're doing great 🔥",
            style: AppTextStyles.subtitleDark(
              AppTextStyles.bodyMedium,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: .68,
              minHeight: 10,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation(
                AppColors.primary,
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Item(
                icon: Icons.check_circle_rounded,
                value: "12",
                title: "Done",
                color: Colors.green,
              ),
              _Item(
                icon: Icons.schedule_rounded,
                value: "5",
                title: "Left",
                color: Colors.orange,
              ),
              _Item(
                icon: Icons.local_fire_department_rounded,
                value: "17",
                title: "Streak",
                color: Colors.redAccent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final String value;
  final String title;
  final Color color;

  const _Item({
    required this.icon,
    required this.value,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: color,
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: AppTextStyles.onDark(
            AppTextStyles.titleLarge,
          ),
        ),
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
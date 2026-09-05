import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_text_styles.dart';

class MissionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool completed;
  final int streak;
  final VoidCallback? onTap;

  const MissionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.completed = false,
    this.streak = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.lg,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkSurface,
          borderRadius: AppRadius.lg,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(.15),
                borderRadius: AppRadius.md,
              ),
              child: Icon(
                icon,
                color: color,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.onDark(
                      AppTextStyles.titleMedium,
                    ).copyWith(
                      decoration: completed ? TextDecoration.lineThrough : null,
                      color: completed ? Colors.white54 : Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (streak > 0) ...[
                        const Icon(
                          Icons.local_fire_department_rounded,
                          color: Colors.orange,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "$streak  •  ",
                          style: AppTextStyles.subtitleDark(
                            AppTextStyles.bodySmall,
                          ).copyWith(color: Colors.orange),
                        ),
                      ],
                      Text(
                        subtitle,
                        style: AppTextStyles.subtitleDark(
                          AppTextStyles.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onTap,
              icon: Icon(
                completed
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: completed
                    ? Colors.green
                    : AppColors.darkSubtitle,
                size: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class HeroStatItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String title;

  const HeroStatItem({
    super.key,
    required this.icon,
    required this.color,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.04),
          borderRadius: AppRadius.lg,
          border: Border.all(
            color: Colors.white.withOpacity(.06),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 22,
            ),
            const SizedBox(height: 8),
            FittedBox( // استخدام FittedBox لضمان عدم خروج الرقم عن حدود الكارت
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: AppTextStyles.onDark(
                  AppTextStyles.titleLarge,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.subtitleDark(
                AppTextStyles.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}